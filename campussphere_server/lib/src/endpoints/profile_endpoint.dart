import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import '../logic/career_catalog.dart' as catalog;
import 'common.dart';

/// Student profiles and onboarding data.
class ProfileEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// The signed-in student's profile, or null if onboarding is not done.
  Future<StudentProfile?> me(Session session) => myProfileOrNull(session);

  /// Creates or updates the signed-in student's profile.
  Future<StudentProfile> save(Session session, StudentProfile input) async {
    if (input.fullName.trim().isEmpty) {
      throw CampusException(message: 'Please enter your name.');
    }
    if (input.year < 1 || input.year > 5) {
      throw CampusException(message: 'Year must be between 1 and 5.');
    }
    if (input.careerGoal != null &&
        catalog.trackByKey(input.careerGoal) == null) {
      throw CampusException(message: 'Unknown career goal.');
    }
    final existing = await myProfileOrNull(session);
    final cleaned = input.copyWith(
      fullName: input.fullName.trim(),
      skills: {
        ...input.skills.map((s) => s.trim()).where((s) => s.isNotEmpty),
      }.toList(),
      interests: input.interests.toSet().toList(),
      githubUrl: cleanUrl(input.githubUrl),
      leetcodeUrl: cleanUrl(input.leetcodeUrl),
      codechefUrl: cleanUrl(input.codechefUrl),
      linkedinUrl: cleanUrl(input.linkedinUrl),
      weeklyHours: input.weeklyHours.clamp(1, 40),
      isSample: false,
    );
    if (existing == null) {
      return StudentProfile.db.insertRow(
        session,
        cleaned.copyWith(
          id: null,
          authUserId: session.authenticated!.authUserId,
          createdAt: DateTime.now().toUtc(),
        ),
      );
    }
    return StudentProfile.db.updateRow(
      session,
      cleaned.copyWith(
        id: existing.id,
        authUserId: existing.authUserId,
        createdAt: existing.createdAt,
      ),
    );
  }

  /// A profile with its projects and contributions. Null id means "mine".
  Future<ProfileView> view(Session session, int? profileId) async {
    final me = await requireProfile(session);
    final profile = profileId == null || profileId == me.id
        ? me
        : await StudentProfile.db.findById(session, profileId);
    if (profile == null) {
      throw CampusException(message: 'Profile not found.');
    }
    final isMe = profile.id == me.id;

    final projects = await Project.db.find(
      session,
      where: (t) => t.ownerId.equals(profile.id!),
      orderBy: (t) => t.createdAt.desc(),
    );
    final contributions = await ProjectContribution.db.find(
      session,
      where: (t) => t.profileId.equals(profile.id!),
      orderBy: (t) => t.createdAt.desc(),
    );
    final contribProjects = await projectsById(
      session,
      contributions.map((c) => c.projectId),
    );

    return ProfileView(
      // Links are only shown to others when the student consented.
      profile: isMe || profile.linksConsent
          ? profile
          : profile.copyWith(
              githubUrl: null,
              leetcodeUrl: null,
              codechefUrl: null,
              linkedinUrl: null,
            ),
      isMe: isMe,
      projects: projects,
      contributions: [
        for (final c in contributions)
          ContributionView(
            contribution: c,
            projectTitle: contribProjects[c.projectId]?.title ?? '',
            projectIsSample: contribProjects[c.projectId]?.isSample ?? false,
            isProjectOwner: contribProjects[c.projectId]?.ownerId == me.id,
          ),
      ],
    );
  }

  Future<List<CareerTrackInfo>> careerTracks(Session session) async => [
    for (final t in catalog.careerTracks)
      CareerTrackInfo(
        key: t.key,
        title: t.title,
        description: t.description,
        focusSkills: t.focusSkills,
      ),
  ];

  Future<List<String>> skillCatalog(Session session) async =>
      catalog.skillSuggestions;

  /// Deletes the signed-in student's profile and everything attached to it
  /// (projects, applications, roadmap, saved opportunities).
  Future<void> deleteMyData(Session session) async {
    final me = await myProfileOrNull(session);
    if (me != null) await StudentProfile.db.deleteRow(session, me);
  }
}
