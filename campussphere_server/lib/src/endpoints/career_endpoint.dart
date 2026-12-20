import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../logic/assessment.dart';
import '../logic/career_catalog.dart';
import '../logic/matching.dart';
import 'common.dart';

/// CareerCompass: rubric-based assessment and a personal roadmap.
class CareerEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Sets the career goal and rebuilds the roadmap for it.
  Future<CareerAssessment> setGoal(Session session, String trackKey) async {
    final me = await requireProfile(session);
    if (trackByKey(trackKey) == null) {
      throw CampusException(message: 'Unknown career goal.');
    }
    final updated = await StudentProfile.db.updateRow(
      session,
      me.copyWith(careerGoal: trackKey),
    );
    await _rebuildRoadmap(session, updated);
    return (await _assessment(session, updated))!;
  }

  /// Current assessment, or null when no career goal is set.
  Future<CareerAssessment?> assessment(Session session) async {
    final me = await requireProfile(session);
    return _assessment(session, me);
  }

  Future<List<RoadmapTask>> roadmap(Session session) async {
    final me = await requireProfile(session);
    return _tasks(session, me);
  }

  /// Re-plans unfinished tasks against the current evidence, e.g. after
  /// adding skills or joining a project. Completed tasks are kept.
  Future<List<RoadmapTask>> regenerateRoadmap(Session session) async {
    final me = await requireProfile(session);
    await _rebuildRoadmap(session, me);
    return _tasks(session, me);
  }

  Future<CareerAssessment> setTaskDone(
    Session session,
    int taskId,
    bool done,
  ) async {
    final me = await requireProfile(session);
    final task = await RoadmapTask.db.findById(session, taskId);
    if (task == null || task.profileId != me.id) {
      throw CampusException(message: 'Task not found.');
    }
    await RoadmapTask.db.updateRow(
      session,
      task.copyWith(
        completed: done,
        completedAt: done ? DateTime.now().toUtc() : null,
      ),
    );
    return (await _assessment(session, me))!;
  }

  Future<List<RoadmapTask>> _tasks(Session session, StudentProfile me) =>
      RoadmapTask.db.find(
        session,
        where: (t) =>
            t.profileId.equals(me.id!) & t.trackKey.equals(me.careerGoal ?? ''),
        orderByList: (t) => [t.dayIndex.asc(), t.id.asc()],
      );

  Future<List<ContributionEvidence>> _evidence(
    Session session,
    StudentProfile me,
  ) async {
    final contributions = await ProjectContribution.db.find(
      session,
      where: (t) => t.profileId.equals(me.id!),
    );
    final projects = await projectsById(
      session,
      contributions.map((c) => c.projectId),
    );
    return [
      for (final c in contributions)
        ContributionEvidence(
          c,
          projects[c.projectId]?.title ?? 'a project',
          projects[c.projectId]?.isSample ?? false,
        ),
    ];
  }

  Future<void> _rebuildRoadmap(Session session, StudentProfile me) async {
    final track = trackByKey(me.careerGoal);
    if (track == null) return;
    final existing = await _tasks(session, me);
    final completed = existing.where((t) => t.completed).toList();
    final core = assess(track, me, await _evidence(session, me), completed);
    final fresh = buildRoadmap(me.id!, me, core);

    await session.db.transaction((tx) async {
      await RoadmapTask.db.deleteWhere(
        session,
        where: (t) =>
            t.profileId.equals(me.id!) &
            t.trackKey.equals(track.key) &
            t.completed.equals(false),
        transaction: tx,
      );
      if (fresh.isNotEmpty) {
        await RoadmapTask.db.insert(session, fresh, transaction: tx);
      }
    });
  }

  Future<CareerAssessment?> _assessment(
    Session session,
    StudentProfile me,
  ) async {
    final track = trackByKey(me.careerGoal);
    if (track == null) return null;
    final tasks = await _tasks(session, me);
    final evidence = await _evidence(session, me);
    final joined = {for (final e in evidence) e.contribution.projectId};
    final core = assess(
      track,
      me,
      evidence,
      tasks.where((t) => t.completed).toList(),
    );

    // Practice on real projects: open roles that use a gap skill.
    final gaps = core.gapSkills;
    final openVacancies = await ProjectVacancy.db.find(
      session,
      where: (t) => t.status.equals(VacancyStatus.open),
    );
    final practiceIds = <int>{
      for (final v in openVacancies)
        if (overlap(gaps, [
              ...v.requiredSkills,
              ...v.niceToHaveSkills,
            ]).isNotEmpty ||
            overlap(track.focusSkills, v.requiredSkills).isNotEmpty)
          v.projectId,
    };
    final practice = (await buildFeedItems(
      session,
      me,
      (await projectsById(session, practiceIds)).values
          .where((p) => p.ownerId != me.id && !joined.contains(p.id))
          .toList(),
    ))..sort((a, b) => b.match.score.compareTo(a.match.score));

    return CareerAssessment(
      trackKey: track.key,
      trackTitle: track.title,
      overallProgress: core.overallProgress,
      categories: core.categories,
      verifiedCount: core.count(EvidenceSource.verified),
      selfReportedCount: core.count(EvidenceSource.selfReported),
      inferredCount: core.count(EvidenceSource.inferred),
      gapSkills: gaps,
      // Skip tasks whose criterion other evidence has already met.
      nextTask: tasks
          .where((t) => !t.completed && core.unmetKeys.contains(t.criterionKey))
          .firstOrNull,
      practiceProjects: practice.take(4).toList(),
      disclaimer: assessmentDisclaimer,
    );
  }
}
