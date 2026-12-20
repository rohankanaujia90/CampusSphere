import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import '../logic/matching.dart';

/// Profile of the signed-in user, or null before onboarding.
Future<StudentProfile?> myProfileOrNull(Session session) async {
  final authUserId = session.authenticated?.authUserId;
  if (authUserId == null) return null;
  return StudentProfile.db.findFirstRow(
    session,
    where: (t) => t.authUserId.equals(authUserId),
  );
}

Future<StudentProfile> requireProfile(Session session) async {
  final me = await myProfileOrNull(session);
  if (me == null) {
    throw CampusException(message: 'Create your profile first.');
  }
  return me;
}

Future<Map<int, StudentProfile>> profilesById(
  Session session,
  Iterable<int> ids,
) async {
  final set = ids.toSet();
  if (set.isEmpty) return {};
  final rows = await StudentProfile.db.find(
    session,
    where: (t) => t.id.inSet(set),
  );
  return {for (final p in rows) p.id!: p};
}

Future<Map<int, Project>> projectsById(
  Session session,
  Iterable<int> ids,
) async {
  final set = ids.toSet();
  if (set.isEmpty) return {};
  final rows = await Project.db.find(session, where: (t) => t.id.inSet(set));
  return {for (final p in rows) p.id!: p};
}

/// Builds feed cards for [projects], ranked by relevance to [me].
Future<List<FeedItem>> buildFeedItems(
  Session session,
  StudentProfile me,
  List<Project> projects,
) async {
  if (projects.isEmpty) return [];
  final ids = projects.map((p) => p.id!).toSet();
  final owners = await profilesById(session, projects.map((p) => p.ownerId));
  final liked = (await ProjectLike.db.find(
    session,
    where: (t) => t.profileId.equals(me.id!) & t.projectId.inSet(ids),
  )).map((l) => l.projectId).toSet();
  final saved = (await ProjectBookmark.db.find(
    session,
    where: (t) => t.profileId.equals(me.id!) & t.projectId.inSet(ids),
  )).map((b) => b.projectId).toSet();
  final openRoles = <int, int>{};
  for (final v in await ProjectVacancy.db.find(
    session,
    where: (t) => t.projectId.inSet(ids) & t.status.equals(VacancyStatus.open),
  )) {
    openRoles[v.projectId] = (openRoles[v.projectId] ?? 0) + 1;
  }

  return [
    for (final p in projects)
      FeedItem(
        project: p,
        ownerName: owners[p.ownerId]?.fullName ?? 'Unknown',
        ownerYear: owners[p.ownerId]?.year ?? 0,
        isLiked: liked.contains(p.id),
        isBookmarked: saved.contains(p.id),
        openRoleCount: openRoles[p.id] ?? 0,
        match: matchProject(me, p),
      ),
  ];
}

/// Sort key for the feed: relevance first, then open roles and popularity.
double feedRank(FeedItem f, int myProfileId) {
  if (f.project.ownerId == myProfileId) return -1;
  return f.match.score +
      (f.openRoleCount > 0 ? 10 : 0) +
      (f.project.likeCount / 10).clamp(0, 5);
}

Future<List<VacancyView>> buildVacancyViews(
  Session session,
  StudentProfile me,
  List<ProjectVacancy> vacancies,
) async {
  if (vacancies.isEmpty) return [];
  final projects = await projectsById(
    session,
    vacancies.map((v) => v.projectId),
  );
  final owners = await profilesById(
    session,
    projects.values.map((p) => p.ownerId),
  );
  final vacancyIds = vacancies.map((v) => v.id!).toSet();
  final apps = await CollaborationApplication.db.find(
    session,
    where: (t) => t.vacancyId.inSet(vacancyIds),
  );

  return [
    for (final v in vacancies)
      if (projects[v.projectId] case final p?)
        VacancyView(
          vacancy: v,
          projectTitle: p.title,
          projectCategory: p.category,
          projectIsSample: p.isSample,
          ownerName: owners[p.ownerId]?.fullName ?? 'Unknown',
          isMine: p.ownerId == me.id,
          applicantCount: apps.where((a) => a.vacancyId == v.id).length,
          myApplicationStatus: apps
              .where((a) => a.vacancyId == v.id && a.applicantId == me.id)
              .firstOrNull
              ?.status,
          match: matchVacancy(me, v),
        ),
  ];
}

Future<List<ApplicationView>> buildApplicationViews(
  Session session,
  List<CollaborationApplication> apps,
) async {
  if (apps.isEmpty) return [];
  final vacancies = {
    for (final v in await ProjectVacancy.db.find(
      session,
      where: (t) => t.id.inSet(apps.map((a) => a.vacancyId).toSet()),
    ))
      v.id!: v,
  };
  final projects = await projectsById(
    session,
    vacancies.values.map((v) => v.projectId),
  );
  final applicants = await profilesById(
    session,
    apps.map((a) => a.applicantId),
  );

  return [
    for (final a in apps)
      if ((vacancies[a.vacancyId], applicants[a.applicantId]) case (
        final v?,
        final applicant?,
      ))
        ApplicationView(
          application: a,
          vacancyRole: v.role,
          projectId: v.projectId,
          projectTitle: projects[v.projectId]?.title ?? '',
          projectIsSample: projects[v.projectId]?.isSample ?? false,
          applicantName: applicant.fullName,
          applicantYear: applicant.year,
          applicantSkills: applicant.skills,
          match: matchVacancy(applicant, v),
        ),
  ];
}

String? cleanUrl(String? url) {
  final u = url?.trim();
  if (u == null || u.isEmpty) return null;
  if (!u.startsWith('http://') && !u.startsWith('https://')) {
    return 'https://$u';
  }
  return u;
}
