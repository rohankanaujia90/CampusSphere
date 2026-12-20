import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../logic/deadline_planner.dart' as planner;
import '../logic/matching.dart';
import 'common.dart';

/// Opportunity Radar: listings, tracking and Deadline Intelligence plans.
class OpportunityEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Upcoming opportunities ranked by fit. Past ones are left out.
  Future<List<OpportunityView>> list(
    Session session,
    OpportunityType? type,
    String? query,
  ) async {
    final me = await requireProfile(session);
    final now = DateTime.now().toUtc();
    var opps = await Opportunity.db.find(
      session,
      where: type == null ? null : (t) => t.type.equals(type),
    );
    final q = query?.trim().toLowerCase();
    if (q != null && q.isNotEmpty) {
      opps = opps
          .where(
            (o) =>
                o.title.toLowerCase().contains(q) ||
                o.organizer.toLowerCase().contains(q) ||
                o.domains.any((d) => d.toLowerCase().contains(q)),
          )
          .toList();
    }
    opps = opps.where((o) => planner.nextDeadline(o, now) != null).toList();
    final saved = await _savedFor(session, me, opps.map((o) => o.id!));
    final views = [for (final o in opps) _view(me, o, saved[o.id], now)];
    views.sort((a, b) => b.match.score.compareTo(a.match.score));
    return views;
  }

  /// Saves an opportunity and creates its preparation plan.
  Future<PrepPlan> save(Session session, int opportunityId) async {
    final me = await requireProfile(session);
    final opp = await Opportunity.db.findById(session, opportunityId);
    if (opp == null) throw CampusException(message: 'Opportunity not found.');
    final existing = await SavedOpportunity.db.findFirstRow(
      session,
      where: (t) =>
          t.profileId.equals(me.id!) & t.opportunityId.equals(opportunityId),
    );
    if (existing != null) return _plan(session, me, existing);

    final saved = await session.db.transaction((tx) async {
      final saved = await SavedOpportunity.db.insertRow(
        session,
        SavedOpportunity(profileId: me.id!, opportunityId: opportunityId),
        transaction: tx,
      );
      await PreparationTask.db.insert(
        session,
        planner.generatePlan(saved.id!, opp, DateTime.now().toUtc()),
        transaction: tx,
      );
      return saved;
    });
    return _plan(session, me, saved);
  }

  Future<void> unsave(Session session, int opportunityId) async {
    final me = await requireProfile(session);
    await SavedOpportunity.db.deleteWhere(
      session,
      where: (t) =>
          t.profileId.equals(me.id!) & t.opportunityId.equals(opportunityId),
    );
  }

  Future<PrepPlan> setStatus(
    Session session,
    int savedId,
    TrackingStatus status,
  ) async {
    final me = await requireProfile(session);
    final saved = await _ownedSaved(session, me, savedId);
    final updated = await SavedOpportunity.db.updateRow(
      session,
      saved.copyWith(status: status),
    );
    // Registering completes the registration step; submitting completes all.
    final tasks = await _tasks(session, savedId);
    final now = DateTime.now().toUtc();
    final toComplete = tasks.where(
      (t) =>
          !t.completed &&
          (status == TrackingStatus.submitted ||
              (status == TrackingStatus.registered &&
                  t.kind == 'registration')),
    );
    if (toComplete.isNotEmpty) {
      await PreparationTask.db.update(session, [
        for (final t in toComplete)
          t.copyWith(completed: true, completedAt: now),
      ]);
    }
    return _plan(session, me, updated);
  }

  Future<PrepPlan> plan(Session session, int savedId) async {
    final me = await requireProfile(session);
    return _plan(session, me, await _ownedSaved(session, me, savedId));
  }

  Future<PrepPlan> setPrepTaskDone(
    Session session,
    int taskId,
    bool done,
  ) async {
    final me = await requireProfile(session);
    final task = await PreparationTask.db.findById(session, taskId);
    if (task == null) throw CampusException(message: 'Task not found.');
    final saved = await _ownedSaved(session, me, task.savedOpportunityId);
    await PreparationTask.db.updateRow(
      session,
      task.copyWith(
        completed: done,
        completedAt: done ? DateTime.now().toUtc() : null,
      ),
    );
    return _plan(session, me, saved);
  }

  /// Re-spaces unfinished tasks over the time that is left.
  Future<PrepPlan> replan(Session session, int savedId) async {
    final me = await requireProfile(session);
    final saved = await _ownedSaved(session, me, savedId);
    final opp = (await Opportunity.db.findById(session, saved.opportunityId))!;
    final updated = planner.replan(
      await _tasks(session, savedId),
      opp,
      DateTime.now().toUtc(),
    );
    if (updated.isNotEmpty) await PreparationTask.db.update(session, updated);
    return _plan(session, me, saved);
  }

  /// Every saved opportunity with its plan, soonest deadline first.
  Future<List<PrepPlan>> tracker(Session session) async {
    final me = await requireProfile(session);
    final saved = await SavedOpportunity.db.find(
      session,
      where: (t) => t.profileId.equals(me.id!),
    );
    final plans = [for (final s in saved) await _plan(session, me, s)];
    plans.sort((a, b) {
      final da = a.view.nextDeadline, db = b.view.nextDeadline;
      if (da == null) return 1;
      if (db == null) return -1;
      return da.compareTo(db);
    });
    return plans;
  }

  Future<PrepPlan> _plan(
    Session session,
    StudentProfile me,
    SavedOpportunity saved,
  ) async {
    final now = DateTime.now().toUtc();
    final opp = (await Opportunity.db.findById(session, saved.opportunityId))!;
    final tasks = await _tasks(session, saved.id!);
    final next = planner.pickNextTask(tasks, opp, now);

    // Teammate suggestions for team events: students covering a required
    // skill this student lacks (or any required skill).
    var teammates = <TeammateSuggestion>[];
    if (opp.teamSizeMax > 1) {
      final gaps = missing(opp.requiredSkills, me.skills);
      final wanted = gaps.isEmpty ? opp.requiredSkills : gaps;
      final others = await StudentProfile.db.find(
        session,
        where: (t) => t.id.notEquals(me.id!),
        limit: 200,
      );
      teammates =
          [
            for (final p in others)
              if (overlap(wanted, p.skills) case final hit when hit.isNotEmpty)
                TeammateSuggestion(
                  profileId: p.id!,
                  name: p.fullName,
                  year: p.year,
                  matchingSkills: hit,
                ),
          ]..sort(
            (a, b) =>
                b.matchingSkills.length.compareTo(a.matchingSkills.length),
          );
      teammates = teammates.take(4).toList();
    }

    return PrepPlan(
      view: _view(me, opp, saved, now),
      tasks: tasks,
      nextTask: next?.$1,
      nextTaskReason: next?.$2,
      overdueCount: tasks
          .where((t) => !t.completed && t.dueDate.isBefore(now))
          .length,
      completedCount: tasks.where((t) => t.completed).length,
      teammates: teammates,
    );
  }

  OpportunityView _view(
    StudentProfile me,
    Opportunity o,
    SavedOpportunity? saved,
    DateTime now,
  ) {
    final next = planner.nextDeadline(o, now);
    return OpportunityView(
      opportunity: o,
      saved: saved,
      match: matchOpportunity(me, o),
      nextDeadline: next?.$1,
      nextDeadlineLabel: next?.$2,
      daysLeft: next == null ? null : planner.daysUntil(next.$1, now),
    );
  }

  Future<Map<int, SavedOpportunity>> _savedFor(
    Session session,
    StudentProfile me,
    Iterable<int> ids,
  ) async {
    final set = ids.toSet();
    if (set.isEmpty) return {};
    final rows = await SavedOpportunity.db.find(
      session,
      where: (t) => t.profileId.equals(me.id!) & t.opportunityId.inSet(set),
    );
    return {for (final s in rows) s.opportunityId: s};
  }

  Future<List<PreparationTask>> _tasks(Session session, int savedId) =>
      PreparationTask.db.find(
        session,
        where: (t) => t.savedOpportunityId.equals(savedId),
        orderBy: (t) => t.sortOrder,
      );

  Future<SavedOpportunity> _ownedSaved(
    Session session,
    StudentProfile me,
    int savedId,
  ) async {
    final saved = await SavedOpportunity.db.findById(session, savedId);
    if (saved == null || saved.profileId != me.id) {
      throw CampusException(message: 'Saved opportunity not found.');
    }
    return saved;
  }
}
