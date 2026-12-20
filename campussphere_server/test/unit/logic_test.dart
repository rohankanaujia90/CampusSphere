import 'package:campussphere_server/src/generated/protocol.dart';
import 'package:campussphere_server/src/logic/assessment.dart';
import 'package:campussphere_server/src/logic/career_catalog.dart';
import 'package:campussphere_server/src/logic/deadline_planner.dart';
import 'package:campussphere_server/src/logic/matching.dart';
import 'package:test/test.dart';

StudentProfile student({
  List<String> skills = const ['Flutter', 'Dart'],
  String? goal = 'mobile',
  int hours = 6,
  String? github,
  bool consent = true,
}) => StudentProfile(
  id: 1,
  fullName: 'Test Student',
  college: 'Test College',
  department: 'CSE',
  year: 2,
  skills: skills,
  interests: ['App'],
  careerGoal: goal,
  weeklyHours: hours,
  githubUrl: github,
  linksConsent: consent,
);

void main() {
  group('matchVacancy', () {
    final vacancy = ProjectVacancy(
      projectId: 1,
      role: 'Flutter developer',
      responsibilities: '',
      requiredSkills: ['Flutter', 'Dart'],
      niceToHaveSkills: ['REST APIs'],
      hoursPerWeek: 5,
    );

    test('full skill match scores 100 and explains why', () {
      final m = matchVacancy(student(), vacancy);
      expect(m.score, 100);
      expect(m.missingSkills, isEmpty);
      expect(m.isStretch, isFalse);
      expect(m.reasons, contains('You listed Flutter, Dart'));
      expect(m.reasons, contains('Fits your 6 h/week availability'));
    });

    test('partial match on a learner-friendly role is a stretch', () {
      final m = matchVacancy(student(skills: ['flutter']), vacancy);
      expect(m.score, 50);
      expect(m.missingSkills, ['Dart']);
      expect(m.isStretch, isTrue);
    });

    test('flags insufficient availability', () {
      final m = matchVacancy(student(hours: 2), vacancy);
      expect(m.reasons, contains('Needs 5 h/week, you have 2'));
    });
  });

  group('assessment', () {
    final track = trackByKey('mobile')!;

    test('self-reported skills meet criteria but are labelled as such', () {
      final core = assess(track, student(), [], []);
      final flutter = core.categories
          .expand((c) => c.criteria)
          .firstWhere((c) => c.key == 'mob_core_flutter');
      expect(flutter.met, isTrue);
      expect(flutter.source, EvidenceSource.selfReported);
      expect(core.overallProgress, inInclusiveRange(1, 99));
    });

    test('team criterion is only met by an owner-confirmed contribution', () {
      final before = assess(track, student(), [], []);
      expect(before.unmetKeys, contains('mob_prod_team'));

      final contribution = ContributionEvidence(
        ProjectContribution(
          projectId: 9,
          profileId: 1,
          role: 'Flutter developer',
          skills: ['Flutter', 'Dart'],
        ),
        'Campus Assistant',
        false,
      );
      final after = assess(track, student(), [contribution], []);
      final team = after.categories
          .expand((c) => c.criteria)
          .firstWhere((c) => c.key == 'mob_prod_team');
      expect(team.met, isTrue);
      expect(team.source, EvidenceSource.verified);
      expect(after.overallProgress, greaterThan(before.overallProgress));
    });

    test('linked profiles are inferred, and only with consent', () {
      final withConsent = assess(
        track,
        student(github: 'https://github.com/x'),
        [],
        [],
      );
      final repo = withConsent.categories
          .expand((c) => c.criteria)
          .firstWhere((c) => c.key == 'mob_prod_github');
      expect(repo.source, EvidenceSource.inferred);

      final noConsent = assess(
        track,
        student(github: 'https://github.com/x', consent: false),
        [],
        [],
      );
      expect(noConsent.unmetKeys, contains('mob_prod_github'));
    });

    test('roadmap covers exactly the unmet criteria within daily budget', () {
      final core = assess(track, student(), [], []);
      final tasks = buildRoadmap(1, student(), core);
      expect(tasks.map((t) => t.criterionKey).toSet(), core.unmetKeys);
      expect(tasks.first.dayIndex, 0);
    });
  });

  group('deadline planner', () {
    final now = DateTime.utc(2026, 10, 26, 12);
    final hackathon = Opportunity(
      id: 1,
      title: 'Hack',
      organizer: 'Org',
      type: OpportunityType.hackathon,
      domains: [],
      description: '',
      eligibility: 'Students',
      registrationDeadline: now.add(const Duration(days: 2)),
      submissionDeadline: now.add(const Duration(days: 7)),
      mode: 'Online',
      requiredSkills: [],
      deliverables: ['Demo video', 'Pitch deck'],
    );

    test('plan ends at the deadline and includes registration', () {
      final tasks = generatePlan(1, hackathon, now);
      expect(tasks.any((t) => t.kind == 'registration'), isTrue);
      expect(
        tasks.firstWhere((t) => t.kind == 'registration').dueDate,
        hackathon.registrationDeadline,
      );
      expect(tasks.last.kind, 'submit');
      expect(tasks.last.dueDate, hackathon.submissionDeadline);
      expect(tasks.any((t) => t.title == 'Prepare: Pitch deck'), isTrue);
      // The demo video is already covered by the default demo step.
      expect(tasks.where((t) => t.kind == 'demo').length, 1);
      for (var i = 1; i < tasks.length; i++) {
        expect(tasks[i].dueDate.isBefore(tasks[i - 1].dueDate), isFalse);
      }
    });

    test('a pending demo video jumps the queue near the deadline', () {
      final tasks = [
        for (final t in generatePlan(1, hackathon, now))
          t.kind == 'registration' ? t.copyWith(completed: true) : t,
      ];
      final late = hackathon.submissionDeadline!.subtract(
        const Duration(days: 2),
      );
      final (next, reason) = pickNextTask(tasks, hackathon, late)!;
      expect(next.kind, 'demo');
      expect(reason, contains('demo video is still pending'));
    });

    test('replan spreads open tasks between now and the deadline', () {
      final tasks = [
        for (final (i, t) in generatePlan(1, hackathon, now).indexed)
          t.copyWith(id: i),
      ];
      final later = now.add(const Duration(days: 5));
      final updated = replan(tasks, hackathon, later);
      expect(updated, isNotEmpty);
      expect(updated.every((t) => !t.dueDate.isBefore(later)), isTrue);
      expect(updated.last.dueDate, hackathon.submissionDeadline);
    });
  });
}
