import 'package:campussphere_client/campussphere_client.dart';
import 'package:flutter/material.dart';

import '../client.dart';
import '../state/app_state.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'profile_screen.dart';

/// Deadline Intelligence plan for one saved opportunity.
class PlanScreen extends StatefulWidget {
  const PlanScreen({super.key, required this.savedId});

  final int savedId;

  @override
  State<PlanScreen> createState() => _PlanScreenState();
}

class _PlanScreenState extends State<PlanScreen> {
  PrepPlan? _plan;
  Object? _error;

  @override
  void initState() {
    super.initState();
    _run(() => client.opportunity.plan(widget.savedId));
  }

  Future<void> _run(Future<PrepPlan> Function() call) async {
    try {
      final plan = await call();
      if (mounted) {
        setState(() {
          _plan = plan;
          _error = null;
        });
      }
      appState.bump();
    } catch (e) {
      if (!mounted) return;
      if (_plan == null) {
        setState(() => _error = e);
      } else {
        showError(context, e);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final plan = _plan;
    return Scaffold(
      appBar: AppBar(title: const Text('Preparation plan')),
      body: _error != null
          ? ErrorView(
              error: _error!,
              onRetry: () =>
                  _run(() => client.opportunity.plan(widget.savedId)),
            )
          : plan == null
          ? const Center(child: CircularProgressIndicator())
          : _body(context, plan),
    );
  }

  Widget _body(BuildContext context, PrepPlan plan) {
    final v = plan.view;
    final o = v.opportunity;
    final saved = v.saved!;
    final scheme = Theme.of(context).colorScheme;
    final now = DateTime.now();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 40),
      children: [
        Text(
          o.title,
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
        ),
        Text(
          '${o.organizer} · ${opportunityTypeLabel(o.type)} · ${o.mode}',
          style: TextStyle(color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            if (o.registrationDeadline != null)
              Tag('Registration ${shortDate(o.registrationDeadline!)}'),
            if (o.submissionDeadline != null)
              Tag('Submission ${shortDate(o.submissionDeadline!)}'),
            if (o.teamSizeMax > 1)
              Tag('Team ${o.teamSizeMin}-${o.teamSizeMax}'),
          ],
        ),
        if (o.isSample) ...[
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF8E6),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              'Sample listing: dates are illustrative for this prototype. '
              'Always confirm requirements and deadlines on the official '
              'site.',
              style: TextStyle(fontSize: 13, color: Color(0xFF8A5A00)),
            ),
          ),
        ],
        if (o.officialUrl != null) ...[
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: OutlinedButton.icon(
              onPressed: () => openLink(context, o.officialUrl!),
              icon: const Icon(Icons.open_in_new_rounded, size: 18),
              label: const Text('Official requirements'),
            ),
          ),
        ],
        const SectionTitle('Status'),
        SegmentedButton<TrackingStatus>(
          segments: const [
            ButtonSegment(value: TrackingStatus.saved, label: Text('Saved')),
            ButtonSegment(
              value: TrackingStatus.registered,
              label: Text('Registered'),
            ),
            ButtonSegment(
              value: TrackingStatus.submitted,
              label: Text('Submitted'),
            ),
          ],
          selected: {saved.status},
          onSelectionChanged: (s) => _run(
            () => client.opportunity.setStatus(saved.id!, s.first),
          ),
        ),
        if (plan.nextTask != null) ...[
          const SizedBox(height: 16),
          Card(
            color: scheme.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.bolt_rounded, color: scheme.primary),
                      const SizedBox(width: 6),
                      Text(
                        'Do this next',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          color: scheme.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    plan.nextTask!.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                  if (plan.nextTaskReason != null) ...[
                    const SizedBox(height: 4),
                    Text(plan.nextTaskReason!),
                  ],
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: FilledButton(
                      onPressed: () => _run(
                        () => client.opportunity.setPrepTaskDone(
                          plan.nextTask!.id!,
                          true,
                        ),
                      ),
                      child: const Text('Mark done'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
        SectionTitle(
          'Checklist · ${plan.completedCount}/${plan.tasks.length}',
          trailing: TextButton.icon(
            onPressed: () => _run(() => client.opportunity.replan(saved.id!)),
            icon: const Icon(Icons.auto_fix_high_rounded, size: 18),
            label: Text(
              plan.overdueCount > 0
                  ? 'Replan (${plan.overdueCount} behind)'
                  : 'Replan',
            ),
          ),
        ),
        for (final t in plan.tasks)
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            value: t.completed,
            onChanged: (done) => _run(
              () => client.opportunity.setPrepTaskDone(t.id!, done ?? false),
            ),
            title: Text(
              t.title,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                decoration: t.completed ? TextDecoration.lineThrough : null,
              ),
            ),
            subtitle: Text(
              t.completed
                  ? 'Done'
                  : t.dueDate.isBefore(now)
                  ? 'Overdue · was due ${shortDate(t.dueDate)}'
                  : 'Due ${shortDate(t.dueDate)}',
              style: TextStyle(
                color: !t.completed && t.dueDate.isBefore(now)
                    ? const Color(0xFFDC2626)
                    : null,
              ),
            ),
            secondary: t.id == plan.nextTask?.id
                ? Icon(Icons.bolt_rounded, color: scheme.primary)
                : null,
          ),
        const SectionTitle('Fit for you'),
        Row(children: [MatchPill(v.match)]),
        const SizedBox(height: 8),
        ReasonList(v.match.reasons),
        if (o.deliverables.isNotEmpty) ...[
          const SectionTitle('Organizer asks for'),
          SkillWrap(o.deliverables),
        ],
        if (plan.teammates.isNotEmpty) ...[
          const SectionTitle('Possible teammates'),
          Text(
            'Students whose skills cover what this needs.',
            style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 13),
          ),
          for (final m in plan.teammates)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(child: Text(m.name[0])),
              title: Text(m.name),
              subtitle: Text(
                '${yearLabel(m.year)} · ${m.matchingSkills.join(', ')}',
              ),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => ProfileScreen(profileId: m.profileId),
                ),
              ),
            ),
        ],
        const SizedBox(height: 16),
        Center(
          child: TextButton(
            onPressed: () async {
              await client.opportunity.unsave(o.id!);
              appState.bump();
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text('Stop tracking'),
          ),
        ),
      ],
    );
  }
}
