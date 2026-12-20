import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'common.dart';

/// TeamUp: project vacancies, applications and contributions.
class TeamUpEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Open roles ranked by how well they fit the signed-in student.
  /// [skill] keeps only roles that require or welcome that skill.
  Future<List<VacancyView>> openRoles(Session session, String? skill) async {
    final me = await requireProfile(session);
    var vacancies = await ProjectVacancy.db.find(
      session,
      where: (t) => t.status.equals(VacancyStatus.open),
      orderBy: (t) => t.createdAt.desc(),
      limit: 200,
    );
    final s = skill?.trim().toLowerCase();
    if (s != null && s.isNotEmpty) {
      vacancies = vacancies
          .where(
            (v) => [
              ...v.requiredSkills,
              ...v.niceToHaveSkills,
            ].any((x) => x.toLowerCase() == s),
          )
          .toList();
    }
    final views = await buildVacancyViews(session, me, vacancies);
    views.sort((a, b) {
      if (a.isMine != b.isMine) return a.isMine ? 1 : -1;
      return b.match.score.compareTo(a.match.score);
    });
    return views;
  }

  Future<ProjectVacancy> addVacancy(Session session, ProjectVacancy v) async {
    final project = await _ownedProject(session, v.projectId);
    if (v.role.trim().isEmpty) {
      throw CampusException(message: 'Role name is required.');
    }
    return ProjectVacancy.db.insertRow(
      session,
      v.copyWith(
        id: null,
        projectId: project.id!,
        role: v.role.trim(),
        status: VacancyStatus.open,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<ProjectVacancy> setVacancyStatus(
    Session session,
    int vacancyId,
    VacancyStatus status,
  ) async {
    final v = await _vacancy(session, vacancyId);
    await _ownedProject(session, v.projectId);
    return ProjectVacancy.db.updateRow(session, v.copyWith(status: status));
  }

  Future<CollaborationApplication> apply(
    Session session,
    int vacancyId,
    String message,
    String? portfolioUrl,
  ) async {
    final me = await requireProfile(session);
    final v = await _vacancy(session, vacancyId);
    final project = (await Project.db.findById(session, v.projectId))!;
    if (project.ownerId == me.id) {
      throw CampusException(message: 'You own this project.');
    }
    if (v.status != VacancyStatus.open) {
      throw CampusException(message: 'This role is no longer open.');
    }
    if (message.trim().length < 10) {
      throw CampusException(
        message: 'Tell the owner a bit about yourself (10+ characters).',
      );
    }
    final existing = await CollaborationApplication.db.findFirstRow(
      session,
      where: (t) =>
          t.vacancyId.equals(vacancyId) & t.applicantId.equals(me.id!),
    );
    if (existing != null) {
      throw CampusException(message: 'You already applied for this role.');
    }
    return CollaborationApplication.db.insertRow(
      session,
      CollaborationApplication(
        vacancyId: vacancyId,
        applicantId: me.id!,
        message: message.trim(),
        portfolioUrl: cleanUrl(portfolioUrl),
      ),
    );
  }

  Future<List<ApplicationView>> myApplications(Session session) async {
    final me = await requireProfile(session);
    final apps = await CollaborationApplication.db.find(
      session,
      where: (t) => t.applicantId.equals(me.id!),
      orderBy: (t) => t.createdAt.desc(),
    );
    return buildApplicationViews(session, apps);
  }

  /// Applications to roles on the signed-in student's projects.
  Future<List<ApplicationView>> incomingApplications(Session session) async {
    final me = await requireProfile(session);
    final myProjects = await Project.db.find(
      session,
      where: (t) => t.ownerId.equals(me.id!),
    );
    if (myProjects.isEmpty) return [];
    final vacancies = await ProjectVacancy.db.find(
      session,
      where: (t) => t.projectId.inSet(myProjects.map((p) => p.id!).toSet()),
    );
    if (vacancies.isEmpty) return [];
    final apps = await CollaborationApplication.db.find(
      session,
      where: (t) => t.vacancyId.inSet(vacancies.map((v) => v.id!).toSet()),
      orderBy: (t) => t.createdAt.desc(),
    );
    return buildApplicationViews(session, apps);
  }

  /// The project owner accepts or rejects an application.
  Future<ApplicationView> decide(
    Session session,
    int applicationId,
    bool accept,
  ) async {
    final app = await _application(session, applicationId);
    final v = await _vacancy(session, app.vacancyId);
    await _ownedProject(session, v.projectId);
    return _decide(session, app, v, accept);
  }

  /// Demo only: sample projects have no real owner, so the applicant may
  /// play the owner's part to walk through the accept flow. Refused for
  /// projects owned by real students.
  Future<ApplicationView> simulateSampleOwnerDecision(
    Session session,
    int applicationId,
    bool accept,
  ) async {
    final me = await requireProfile(session);
    final app = await _application(session, applicationId);
    if (app.applicantId != me.id) {
      throw CampusException(message: 'Not your application.');
    }
    final v = await _vacancy(session, app.vacancyId);
    final project = (await Project.db.findById(session, v.projectId))!;
    if (!project.isSample) {
      throw CampusException(
        message: 'Only the owner of a real project can decide.',
      );
    }
    return _decide(session, app, v, accept);
  }

  /// The contributor describes what they built; the owner confirms it later.
  Future<ProjectContribution> addContributionSummary(
    Session session,
    int contributionId,
    String summary,
  ) async {
    final me = await requireProfile(session);
    final c = await ProjectContribution.db.findById(session, contributionId);
    if (c == null || c.profileId != me.id) {
      throw CampusException(message: 'Contribution not found.');
    }
    if (summary.trim().isEmpty) {
      throw CampusException(message: 'Describe what you contributed.');
    }
    return ProjectContribution.db.updateRow(
      session,
      c.copyWith(summary: summary.trim(), summaryConfirmed: false),
    );
  }

  /// The project owner confirms a contribution summary. On sample projects
  /// the contributor may simulate this (demo only).
  Future<ProjectContribution> confirmContribution(
    Session session,
    int contributionId,
  ) async {
    final me = await requireProfile(session);
    final c = await ProjectContribution.db.findById(session, contributionId);
    if (c == null) throw CampusException(message: 'Contribution not found.');
    final project = (await Project.db.findById(session, c.projectId))!;
    final allowed =
        project.ownerId == me.id || (project.isSample && c.profileId == me.id);
    if (!allowed) {
      throw CampusException(message: 'Only the project owner can confirm.');
    }
    if (c.summary == null) {
      throw CampusException(message: 'There is no summary to confirm yet.');
    }
    return ProjectContribution.db.updateRow(
      session,
      c.copyWith(summaryConfirmed: true),
    );
  }

  Future<ApplicationView> _decide(
    Session session,
    CollaborationApplication app,
    ProjectVacancy v,
    bool accept,
  ) async {
    if (app.status != ApplicationStatus.pending) {
      throw CampusException(message: 'This application was already decided.');
    }
    final updated = await session.db.transaction((tx) async {
      final decided = await CollaborationApplication.db.updateRow(
        session,
        app.copyWith(
          status: accept
              ? ApplicationStatus.accepted
              : ApplicationStatus.rejected,
          decidedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      if (accept) {
        await ProjectContribution.db.insertRow(
          session,
          ProjectContribution(
            projectId: v.projectId,
            profileId: app.applicantId,
            role: v.role,
            skills: [...v.requiredSkills, ...v.niceToHaveSkills],
          ),
          transaction: tx,
        );
        await ProjectVacancy.db.updateRow(
          session,
          v.copyWith(status: VacancyStatus.filled),
          transaction: tx,
        );
        final project = (await Project.db.findById(
          session,
          v.projectId,
          transaction: tx,
        ))!;
        await Project.db.updateRow(
          session,
          project.copyWith(teamSize: project.teamSize + 1),
          transaction: tx,
        );
      }
      return decided;
    });
    return (await buildApplicationViews(session, [updated])).single;
  }

  Future<Project> _ownedProject(Session session, int projectId) async {
    final me = await requireProfile(session);
    final project = await Project.db.findById(session, projectId);
    if (project == null || project.ownerId != me.id) {
      throw CampusException(message: 'Only the project owner can do that.');
    }
    return project;
  }

  Future<ProjectVacancy> _vacancy(Session session, int id) async {
    final v = await ProjectVacancy.db.findById(session, id);
    if (v == null) throw CampusException(message: 'Role not found.');
    return v;
  }

  Future<CollaborationApplication> _application(Session session, int id) async {
    final a = await CollaborationApplication.db.findById(session, id);
    if (a == null) throw CampusException(message: 'Application not found.');
    return a;
  }
}
