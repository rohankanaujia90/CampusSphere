/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:campussphere_client/src/protocol/collaboration_application.dart'
    as _iohjljfz;
import 'package:campussphere_client/src/protocol/opportunity_type.dart'
    as _irxx88a4;
import 'package:campussphere_client/src/protocol/project.dart' as _i3gw0i6t;
import 'package:campussphere_client/src/protocol/project_comment.dart'
    as _ileo9y5b;
import 'package:campussphere_client/src/protocol/project_contribution.dart'
    as _il5cy3p2;
import 'package:campussphere_client/src/protocol/project_vacancy.dart'
    as _iwlq9t3h;
import 'package:campussphere_client/src/protocol/roadmap_task.dart'
    as _ib6lemdq;
import 'package:campussphere_client/src/protocol/student_profile.dart'
    as _ix49f881;
import 'package:campussphere_client/src/protocol/tracking_status.dart'
    as _i7efzni2;
import 'package:campussphere_client/src/protocol/vacancy_status.dart'
    as _i0dh8ds9;
import 'package:campussphere_client/src/protocol/views/application_view.dart'
    as _iyma1z36;
import 'package:campussphere_client/src/protocol/views/career_assessment.dart'
    as _i1hhvsz7;
import 'package:campussphere_client/src/protocol/views/career_track_info.dart'
    as _i7nsjrjj;
import 'package:campussphere_client/src/protocol/views/feed_item.dart'
    as _ih8fygb8;
import 'package:campussphere_client/src/protocol/views/opportunity_view.dart'
    as _i0b1o517;
import 'package:campussphere_client/src/protocol/views/prep_plan.dart'
    as _i1q1n3tz;
import 'package:campussphere_client/src/protocol/views/profile_view.dart'
    as _il3areti;
import 'package:campussphere_client/src/protocol/views/project_detail.dart'
    as _i4qn5of1;
import 'package:campussphere_client/src/protocol/views/vacancy_view.dart'
    as _i4m5p9wl;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailIdpBaseEndpoint], the email identity provider endpoints
/// are made available on the server and enable the corresponding sign-in widget
/// on the client.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Always returns a account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// CareerCompass: rubric-based assessment and a personal roadmap.
/// {@category Endpoint}
class EndpointCareer extends _isc.EndpointRef {
  EndpointCareer(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'career';

  /// Sets the career goal and rebuilds the roadmap for it.
  _ida.Future<_i1hhvsz7.CareerAssessment> setGoal(String trackKey) =>
      caller.callServerEndpoint<_i1hhvsz7.CareerAssessment>(
        'career',
        'setGoal',
        {'trackKey': trackKey},
      );

  /// Current assessment, or null when no career goal is set.
  _ida.Future<_i1hhvsz7.CareerAssessment?> assessment() =>
      caller.callServerEndpoint<_i1hhvsz7.CareerAssessment?>(
        'career',
        'assessment',
        {},
      );

  _ida.Future<List<_ib6lemdq.RoadmapTask>> roadmap() =>
      caller.callServerEndpoint<List<_ib6lemdq.RoadmapTask>>(
        'career',
        'roadmap',
        {},
      );

  /// Re-plans unfinished tasks against the current evidence, e.g. after
  /// adding skills or joining a project. Completed tasks are kept.
  _ida.Future<List<_ib6lemdq.RoadmapTask>> regenerateRoadmap() =>
      caller.callServerEndpoint<List<_ib6lemdq.RoadmapTask>>(
        'career',
        'regenerateRoadmap',
        {},
      );

  _ida.Future<_i1hhvsz7.CareerAssessment> setTaskDone(
    int taskId,
    bool done,
  ) => caller.callServerEndpoint<_i1hhvsz7.CareerAssessment>(
    'career',
    'setTaskDone',
    {
      'taskId': taskId,
      'done': done,
    },
  );
}

/// Opportunity Radar: listings, tracking and Deadline Intelligence plans.
/// {@category Endpoint}
class EndpointOpportunity extends _isc.EndpointRef {
  EndpointOpportunity(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'opportunity';

  /// Upcoming opportunities ranked by fit. Past ones are left out.
  _ida.Future<List<_i0b1o517.OpportunityView>> list(
    _irxx88a4.OpportunityType? type,
    String? query,
  ) => caller.callServerEndpoint<List<_i0b1o517.OpportunityView>>(
    'opportunity',
    'list',
    {
      'type': type,
      'query': query,
    },
  );

  /// Saves an opportunity and creates its preparation plan.
  _ida.Future<_i1q1n3tz.PrepPlan> save(int opportunityId) =>
      caller.callServerEndpoint<_i1q1n3tz.PrepPlan>(
        'opportunity',
        'save',
        {'opportunityId': opportunityId},
      );

  _ida.Future<void> unsave(int opportunityId) =>
      caller.callServerEndpoint<void>(
        'opportunity',
        'unsave',
        {'opportunityId': opportunityId},
      );

  _ida.Future<_i1q1n3tz.PrepPlan> setStatus(
    int savedId,
    _i7efzni2.TrackingStatus status,
  ) => caller.callServerEndpoint<_i1q1n3tz.PrepPlan>(
    'opportunity',
    'setStatus',
    {
      'savedId': savedId,
      'status': status,
    },
  );

  _ida.Future<_i1q1n3tz.PrepPlan> plan(int savedId) =>
      caller.callServerEndpoint<_i1q1n3tz.PrepPlan>(
        'opportunity',
        'plan',
        {'savedId': savedId},
      );

  _ida.Future<_i1q1n3tz.PrepPlan> setPrepTaskDone(
    int taskId,
    bool done,
  ) => caller.callServerEndpoint<_i1q1n3tz.PrepPlan>(
    'opportunity',
    'setPrepTaskDone',
    {
      'taskId': taskId,
      'done': done,
    },
  );

  /// Re-spaces unfinished tasks over the time that is left.
  _ida.Future<_i1q1n3tz.PrepPlan> replan(int savedId) =>
      caller.callServerEndpoint<_i1q1n3tz.PrepPlan>(
        'opportunity',
        'replan',
        {'savedId': savedId},
      );

  /// Every saved opportunity with its plan, soonest deadline first.
  _ida.Future<List<_i1q1n3tz.PrepPlan>> tracker() =>
      caller.callServerEndpoint<List<_i1q1n3tz.PrepPlan>>(
        'opportunity',
        'tracker',
        {},
      );
}

/// Student profiles and onboarding data.
/// {@category Endpoint}
class EndpointProfile extends _isc.EndpointRef {
  EndpointProfile(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'profile';

  /// The signed-in student's profile, or null if onboarding is not done.
  _ida.Future<_ix49f881.StudentProfile?> me() =>
      caller.callServerEndpoint<_ix49f881.StudentProfile?>(
        'profile',
        'me',
        {},
      );

  /// Creates or updates the signed-in student's profile.
  _ida.Future<_ix49f881.StudentProfile> save(_ix49f881.StudentProfile input) =>
      caller.callServerEndpoint<_ix49f881.StudentProfile>(
        'profile',
        'save',
        {'input': input},
      );

  /// A profile with its projects and contributions. Null id means "mine".
  _ida.Future<_il3areti.ProfileView> view(int? profileId) =>
      caller.callServerEndpoint<_il3areti.ProfileView>(
        'profile',
        'view',
        {'profileId': profileId},
      );

  _ida.Future<List<_i7nsjrjj.CareerTrackInfo>> careerTracks() =>
      caller.callServerEndpoint<List<_i7nsjrjj.CareerTrackInfo>>(
        'profile',
        'careerTracks',
        {},
      );

  _ida.Future<List<String>> skillCatalog() =>
      caller.callServerEndpoint<List<String>>(
        'profile',
        'skillCatalog',
        {},
      );

  /// Deletes the signed-in student's profile and everything attached to it
  /// (projects, applications, roadmap, saved opportunities).
  _ida.Future<void> deleteMyData() => caller.callServerEndpoint<void>(
    'profile',
    'deleteMyData',
    {},
  );
}

/// ProjectVerse: the project feed, project pages and social actions.
/// {@category Endpoint}
class EndpointProject extends _isc.EndpointRef {
  EndpointProject(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'project';

  /// Feed ranked by relevance to the signed-in student. [category] and
  /// [query] (title, tagline or technology) narrow it down.
  _ida.Future<List<_ih8fygb8.FeedItem>> feed(
    String? category,
    String? query,
  ) => caller.callServerEndpoint<List<_ih8fygb8.FeedItem>>(
    'project',
    'feed',
    {
      'category': category,
      'query': query,
    },
  );

  _ida.Future<_i4qn5of1.ProjectDetail> detail(int projectId) =>
      caller.callServerEndpoint<_i4qn5of1.ProjectDetail>(
        'project',
        'detail',
        {'projectId': projectId},
      );

  /// Publishes a project owned by the signed-in student, with its first
  /// vacancies.
  _ida.Future<_i3gw0i6t.Project> create(
    _i3gw0i6t.Project input,
    List<_iwlq9t3h.ProjectVacancy> vacancies,
  ) => caller.callServerEndpoint<_i3gw0i6t.Project>(
    'project',
    'create',
    {
      'input': input,
      'vacancies': vacancies,
    },
  );

  /// Returns whether the project is now liked.
  _ida.Future<bool> toggleLike(int projectId) =>
      caller.callServerEndpoint<bool>(
        'project',
        'toggleLike',
        {'projectId': projectId},
      );

  /// Returns whether the project is now bookmarked.
  _ida.Future<bool> toggleBookmark(int projectId) =>
      caller.callServerEndpoint<bool>(
        'project',
        'toggleBookmark',
        {'projectId': projectId},
      );

  _ida.Future<_ileo9y5b.ProjectComment> addComment(
    int projectId,
    String text,
  ) => caller.callServerEndpoint<_ileo9y5b.ProjectComment>(
    'project',
    'addComment',
    {
      'projectId': projectId,
      'text': text,
    },
  );

  _ida.Future<List<_ih8fygb8.FeedItem>> bookmarks() =>
      caller.callServerEndpoint<List<_ih8fygb8.FeedItem>>(
        'project',
        'bookmarks',
        {},
      );
}

/// TeamUp: project vacancies, applications and contributions.
/// {@category Endpoint}
class EndpointTeamUp extends _isc.EndpointRef {
  EndpointTeamUp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'teamUp';

  /// Open roles ranked by how well they fit the signed-in student.
  /// [skill] keeps only roles that require or welcome that skill.
  _ida.Future<List<_i4m5p9wl.VacancyView>> openRoles(String? skill) =>
      caller.callServerEndpoint<List<_i4m5p9wl.VacancyView>>(
        'teamUp',
        'openRoles',
        {'skill': skill},
      );

  _ida.Future<_iwlq9t3h.ProjectVacancy> addVacancy(
    _iwlq9t3h.ProjectVacancy v,
  ) => caller.callServerEndpoint<_iwlq9t3h.ProjectVacancy>(
    'teamUp',
    'addVacancy',
    {'v': v},
  );

  _ida.Future<_iwlq9t3h.ProjectVacancy> setVacancyStatus(
    int vacancyId,
    _i0dh8ds9.VacancyStatus status,
  ) => caller.callServerEndpoint<_iwlq9t3h.ProjectVacancy>(
    'teamUp',
    'setVacancyStatus',
    {
      'vacancyId': vacancyId,
      'status': status,
    },
  );

  _ida.Future<_iohjljfz.CollaborationApplication> apply(
    int vacancyId,
    String message,
    String? portfolioUrl,
  ) => caller.callServerEndpoint<_iohjljfz.CollaborationApplication>(
    'teamUp',
    'apply',
    {
      'vacancyId': vacancyId,
      'message': message,
      'portfolioUrl': portfolioUrl,
    },
  );

  _ida.Future<List<_iyma1z36.ApplicationView>> myApplications() =>
      caller.callServerEndpoint<List<_iyma1z36.ApplicationView>>(
        'teamUp',
        'myApplications',
        {},
      );

  /// Applications to roles on the signed-in student's projects.
  _ida.Future<List<_iyma1z36.ApplicationView>> incomingApplications() =>
      caller.callServerEndpoint<List<_iyma1z36.ApplicationView>>(
        'teamUp',
        'incomingApplications',
        {},
      );

  /// The project owner accepts or rejects an application.
  _ida.Future<_iyma1z36.ApplicationView> decide(
    int applicationId,
    bool accept,
  ) => caller.callServerEndpoint<_iyma1z36.ApplicationView>(
    'teamUp',
    'decide',
    {
      'applicationId': applicationId,
      'accept': accept,
    },
  );

  /// Demo only: sample projects have no real owner, so the applicant may
  /// play the owner's part to walk through the accept flow. Refused for
  /// projects owned by real students.
  _ida.Future<_iyma1z36.ApplicationView> simulateSampleOwnerDecision(
    int applicationId,
    bool accept,
  ) => caller.callServerEndpoint<_iyma1z36.ApplicationView>(
    'teamUp',
    'simulateSampleOwnerDecision',
    {
      'applicationId': applicationId,
      'accept': accept,
    },
  );

  /// The contributor describes what they built; the owner confirms it later.
  _ida.Future<_il5cy3p2.ProjectContribution> addContributionSummary(
    int contributionId,
    String summary,
  ) => caller.callServerEndpoint<_il5cy3p2.ProjectContribution>(
    'teamUp',
    'addContributionSummary',
    {
      'contributionId': contributionId,
      'summary': summary,
    },
  );

  /// The project owner confirms a contribution summary. On sample projects
  /// the contributor may simulate this (demo only).
  _ida.Future<_il5cy3p2.ProjectContribution> confirmContribution(
    int contributionId,
  ) => caller.callServerEndpoint<_il5cy3p2.ProjectContribution>(
    'teamUp',
    'confirmContribution',
    {'contributionId': contributionId},
  );
}

class Modules {
  Modules(Client client) {
    serverpod_auth_idp = _iaic.Caller(client);
    serverpod_auth_core = _iacc.Caller(client);
  }

  late final _iaic.Caller serverpod_auth_idp;

  late final _iacc.Caller serverpod_auth_core;
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       ) {
    emailIdp = EndpointEmailIdp(this);
    jwtRefresh = EndpointJwtRefresh(this);
    career = EndpointCareer(this);
    opportunity = EndpointOpportunity(this);
    profile = EndpointProfile(this);
    project = EndpointProject(this);
    teamUp = EndpointTeamUp(this);
    modules = Modules(this);
  }

  late final EndpointEmailIdp emailIdp;

  late final EndpointJwtRefresh jwtRefresh;

  late final EndpointCareer career;

  late final EndpointOpportunity opportunity;

  late final EndpointProfile profile;

  late final EndpointProject project;

  late final EndpointTeamUp teamUp;

  late final Modules modules;

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'career': career,
    'opportunity': opportunity,
    'profile': profile,
    'project': project,
    'teamUp': teamUp,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
