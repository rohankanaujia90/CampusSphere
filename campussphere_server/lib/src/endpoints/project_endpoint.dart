import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../logic/matching.dart';
import 'common.dart';

/// ProjectVerse: the project feed, project pages and social actions.
class ProjectEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Feed ranked by relevance to the signed-in student. [category] and
  /// [query] (title, tagline or technology) narrow it down.
  Future<List<FeedItem>> feed(
    Session session,
    String? category,
    String? query,
  ) async {
    final me = await requireProfile(session);
    var projects = await Project.db.find(
      session,
      where: category == null ? null : (t) => t.category.equals(category),
      orderBy: (t) => t.createdAt.desc(),
      limit: 100,
    );
    final q = query?.trim().toLowerCase();
    if (q != null && q.isNotEmpty) {
      projects = projects
          .where(
            (p) =>
                p.title.toLowerCase().contains(q) ||
                p.tagline.toLowerCase().contains(q) ||
                p.techStack.any((s) => s.toLowerCase().contains(q)),
          )
          .toList();
    }
    final items = await buildFeedItems(session, me, projects);
    items.sort((a, b) => feedRank(b, me.id!).compareTo(feedRank(a, me.id!)));
    return items;
  }

  Future<ProjectDetail> detail(Session session, int projectId) async {
    final me = await requireProfile(session);
    final project = await Project.db.findById(session, projectId);
    if (project == null) throw CampusException(message: 'Project not found.');
    final owner = (await StudentProfile.db.findById(session, project.ownerId))!;

    final vacancies = await ProjectVacancy.db.find(
      session,
      where: (t) => t.projectId.equals(projectId),
      orderBy: (t) => t.createdAt,
    );
    final contributions = await ProjectContribution.db.find(
      session,
      where: (t) => t.projectId.equals(projectId),
    );
    final members = await profilesById(
      session,
      contributions.map((c) => c.profileId),
    );
    final comments = await ProjectComment.db.find(
      session,
      where: (t) => t.projectId.equals(projectId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 50,
    );
    final isLiked =
        await ProjectLike.db.count(
          session,
          where: (t) =>
              t.projectId.equals(projectId) & t.profileId.equals(me.id!),
        ) >
        0;
    final isBookmarked =
        await ProjectBookmark.db.count(
          session,
          where: (t) =>
              t.projectId.equals(projectId) & t.profileId.equals(me.id!),
        ) >
        0;

    // Related projects share at least two technologies: a hint that the
    // creators might want to talk, never a claim of duplication.
    final others =
        (await Project.db.find(
              session,
              where: (t) => t.id.notEquals(projectId),
              limit: 100,
            ))
            .where((p) => overlap(project.techStack, p.techStack).length >= 2)
            .take(3)
            .toList();

    return ProjectDetail(
      project: project,
      owner: owner,
      isOwner: owner.id == me.id,
      isLiked: isLiked,
      isBookmarked: isBookmarked,
      vacancies: await buildVacancyViews(session, me, vacancies),
      team: [
        for (final c in contributions)
          ContributorView(
            contributionId: c.id!,
            profileId: c.profileId,
            name: members[c.profileId]?.fullName ?? '',
            role: c.role,
            summary: c.summary,
            summaryConfirmed: c.summaryConfirmed,
          ),
      ],
      comments: comments,
      relatedProjects: await buildFeedItems(session, me, others),
    );
  }

  /// Publishes a project owned by the signed-in student, with its first
  /// vacancies.
  Future<Project> create(
    Session session,
    Project input,
    List<ProjectVacancy> vacancies,
  ) async {
    final me = await requireProfile(session);
    if (input.title.trim().isEmpty || input.tagline.trim().isEmpty) {
      throw CampusException(message: 'Title and tagline are required.');
    }
    return session.db.transaction((tx) async {
      final project = await Project.db.insertRow(
        session,
        input.copyWith(
          id: null,
          ownerId: me.id!,
          title: input.title.trim(),
          tagline: input.tagline.trim(),
          repoUrl: cleanUrl(input.repoUrl),
          demoUrl: cleanUrl(input.demoUrl),
          likeCount: 0,
          commentCount: 0,
          isSample: false,
          createdAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      for (final v in vacancies) {
        if (v.role.trim().isEmpty) continue;
        await ProjectVacancy.db.insertRow(
          session,
          v.copyWith(
            id: null,
            projectId: project.id!,
            status: VacancyStatus.open,
            createdAt: DateTime.now().toUtc(),
          ),
          transaction: tx,
        );
      }
      return project;
    });
  }

  /// Returns whether the project is now liked.
  Future<bool> toggleLike(Session session, int projectId) async {
    final me = await requireProfile(session);
    return session.db.transaction((tx) async {
      final project = await Project.db.findById(
        session,
        projectId,
        transaction: tx,
        lockMode: LockMode.forUpdate,
      );
      if (project == null) throw CampusException(message: 'Project not found.');
      final existing = await ProjectLike.db.findFirstRow(
        session,
        where: (t) =>
            t.projectId.equals(projectId) & t.profileId.equals(me.id!),
        transaction: tx,
      );
      if (existing != null) {
        await ProjectLike.db.deleteRow(session, existing, transaction: tx);
      } else {
        await ProjectLike.db.insertRow(
          session,
          ProjectLike(projectId: projectId, profileId: me.id!),
          transaction: tx,
        );
      }
      final delta = existing == null ? 1 : -1;
      await Project.db.updateRow(
        session,
        project.copyWith(
          likeCount: (project.likeCount + delta).clamp(0, 1 << 30),
        ),
        transaction: tx,
      );
      return existing == null;
    });
  }

  /// Returns whether the project is now bookmarked.
  Future<bool> toggleBookmark(Session session, int projectId) async {
    final me = await requireProfile(session);
    final existing = await ProjectBookmark.db.findFirstRow(
      session,
      where: (t) => t.projectId.equals(projectId) & t.profileId.equals(me.id!),
    );
    if (existing != null) {
      await ProjectBookmark.db.deleteRow(session, existing);
      return false;
    }
    await ProjectBookmark.db.insertRow(
      session,
      ProjectBookmark(projectId: projectId, profileId: me.id!),
    );
    return true;
  }

  Future<ProjectComment> addComment(
    Session session,
    int projectId,
    String text,
  ) async {
    final me = await requireProfile(session);
    final body = text.trim();
    if (body.isEmpty) throw CampusException(message: 'Comment is empty.');
    if (body.length > 500) {
      throw CampusException(message: 'Comments are limited to 500 characters.');
    }
    return session.db.transaction((tx) async {
      final project = await Project.db.findById(
        session,
        projectId,
        transaction: tx,
        lockMode: LockMode.forUpdate,
      );
      if (project == null) throw CampusException(message: 'Project not found.');
      final comment = await ProjectComment.db.insertRow(
        session,
        ProjectComment(
          projectId: projectId,
          profileId: me.id!,
          authorName: me.fullName,
          text: body,
        ),
        transaction: tx,
      );
      await Project.db.updateRow(
        session,
        project.copyWith(commentCount: project.commentCount + 1),
        transaction: tx,
      );
      return comment;
    });
  }

  Future<List<FeedItem>> bookmarks(Session session) async {
    final me = await requireProfile(session);
    final marks = await ProjectBookmark.db.find(
      session,
      where: (t) => t.profileId.equals(me.id!),
      orderBy: (t) => t.createdAt.desc(),
    );
    final projects = await projectsById(session, marks.map((m) => m.projectId));
    return buildFeedItems(session, me, [
      for (final m in marks) ?projects[m.projectId],
    ]);
  }
}
