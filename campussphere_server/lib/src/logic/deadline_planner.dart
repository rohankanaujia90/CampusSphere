/// Deadline Intelligence: turns an opportunity's deadline into a preparation
/// schedule, re-spaces unfinished work as time runs out, and picks the task
/// that matters most right now.
library;

import '../generated/protocol.dart';

class _Step {
  const _Step(this.kind, this.title, this.weight);

  final String kind;
  final String title;

  /// Share of the available time this step gets.
  final double weight;
}

List<_Step> _stepsFor(Opportunity opp) {
  final steps = switch (opp.type) {
    OpportunityType.hackathon || OpportunityType.competition => <_Step>[
      const _Step('planning', 'Plan the idea, scope and team roles', 1),
      const _Step('prototype', 'Build the working prototype', 4),
      const _Step('testing', 'Test the core flow and fix bugs', 1.5),
      const _Step('docs', 'Write the README and project description', 1),
      const _Step('demo', 'Record the demo video', 1.5),
      const _Step('submit', 'Verify all requirements and submit', 0.5),
    ],
    OpportunityType.internship => <_Step>[
      const _Step('planning', 'Read the role and list matching projects', 1),
      const _Step('docs', 'Tailor your resume to the role', 2),
      const _Step('prototype', 'Polish one project to showcase', 3),
      const _Step('docs', 'Write a short cover note', 1),
      const _Step('submit', 'Submit the application', 0.5),
    ],
    OpportunityType.workshop => <_Step>[
      const _Step('planning', 'Check prerequisites and agenda', 1),
      const _Step('prototype', 'Set up your development environment', 2),
      const _Step('submit', 'Confirm attendance', 0.5),
    ],
  };
  // Organizer deliverables that the default steps do not already cover.
  for (final d in opp.deliverables) {
    final lower = d.toLowerCase();
    final covered =
        (lower.contains('video') && steps.any((s) => s.kind == 'demo')) ||
        (lower.contains('repo') && steps.any((s) => s.kind == 'docs'));
    if (!covered) {
      steps.insert(steps.length - 1, _Step('docs', 'Prepare: $d', 1));
    }
  }
  return steps;
}

DateTime? planDeadline(Opportunity opp) =>
    opp.submissionDeadline ?? opp.registrationDeadline;

/// Next deadline still ahead of [now], with its label.
(DateTime, String)? nextDeadline(Opportunity opp, DateTime now) {
  final reg = opp.registrationDeadline;
  if (reg != null && reg.isAfter(now)) return (reg, 'Registration');
  final sub = opp.submissionDeadline;
  if (sub != null && sub.isAfter(now)) return (sub, 'Submission');
  return null;
}

int daysUntil(DateTime when, DateTime now) =>
    (when.difference(now).inHours / 24).ceil();

/// Spreads [weights] over the time between [start] and [end], returning the
/// due date of each step (the end of its share).
List<DateTime> _spread(List<double> weights, DateTime start, DateTime end) {
  final total = weights.fold<double>(0, (a, b) => a + b);
  final span = end.difference(start);
  if (span.isNegative || total == 0) {
    return [for (final _ in weights) end];
  }
  var acc = 0.0;
  return [
    for (final w in weights) start.add(span * ((acc += w) / total)),
  ];
}

List<PreparationTask> generatePlan(
  int savedId,
  Opportunity opp,
  DateTime now,
) {
  final deadline = planDeadline(opp) ?? now.add(const Duration(days: 14));
  final steps = _stepsFor(opp);
  final tasks = <PreparationTask>[];
  var order = 0;

  final reg = opp.registrationDeadline;
  if (reg != null && reg.isAfter(now) && opp.submissionDeadline != null) {
    tasks.add(
      PreparationTask(
        savedOpportunityId: savedId,
        kind: 'registration',
        title: 'Register before the registration deadline',
        sortOrder: order++,
        dueDate: reg,
      ),
    );
  }
  final dues = _spread([for (final s in steps) s.weight], now, deadline);
  for (var i = 0; i < steps.length; i++) {
    tasks.add(
      PreparationTask(
        savedOpportunityId: savedId,
        kind: steps[i].kind,
        title: steps[i].title,
        sortOrder: order++,
        dueDate: dues[i],
      ),
    );
  }
  // The registration deadline can fall after early steps; list by due date.
  final sorted = tasks.indexed.toList()
    ..sort((a, b) {
      final byDate = a.$2.dueDate.compareTo(b.$2.dueDate);
      return byDate != 0 ? byDate : a.$1.compareTo(b.$1);
    });
  return [
    for (final (i, (_, t)) in sorted.indexed) t.copyWith(sortOrder: i),
  ];
}

/// Re-spaces unfinished tasks between now and the deadline, keeping their
/// order. Completed tasks and fixed registration deadlines are untouched.
List<PreparationTask> replan(
  List<PreparationTask> tasks,
  Opportunity opp,
  DateTime now,
) {
  final deadline = planDeadline(opp);
  if (deadline == null) return const [];
  final open =
      tasks.where((t) => !t.completed && t.kind != 'registration').toList()
        ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
  final dues = _spread([for (final _ in open) 1.0], now, deadline);
  return [
    for (var i = 0; i < open.length; i++) open[i].copyWith(dueDate: dues[i]),
  ];
}

/// Chooses the task to do next and explains why.
(PreparationTask, String)? pickNextTask(
  List<PreparationTask> tasks,
  Opportunity opp,
  DateTime now,
) {
  final open = tasks.where((t) => !t.completed).toList()
    ..sort((a, b) => a.dueDate.compareTo(b.dueDate));
  if (open.isEmpty) return null;

  final overdue = open.where((t) => t.dueDate.isBefore(now)).toList();
  final deadline = planDeadline(opp);
  final days = deadline == null ? null : daysUntil(deadline, now);

  // Without a demo video most submissions are rejected outright, so a
  // pending demo jumps the queue once the deadline is close.
  final demo = open.where((t) => t.kind == 'demo').firstOrNull;
  if (demo != null && days != null && days <= 3) {
    return (
      demo,
      'The demo video is still pending with $days day${days == 1 ? '' : 's'} '
          'left. Record it before polishing anything else.',
    );
  }
  final reg = open.where((t) => t.kind == 'registration').firstOrNull;
  if (reg != null && daysUntil(reg.dueDate, now) <= 2) {
    return (reg, 'Registration closes soon. Without it nothing else counts.');
  }
  if (overdue.isNotEmpty) {
    return (
      overdue.first,
      '${overdue.length} task${overdue.length == 1 ? ' is' : 's are'} '
          'behind schedule. Catch up here first, or replan.',
    );
  }
  return (open.first, 'Next on your schedule.');
}
