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
import 'package:campussphere_server/src/generated/opportunity_type.dart'
    as _iykh4903;
import 'package:campussphere_server/src/generated/project.dart' as _ivetpjab;
import 'package:campussphere_server/src/generated/project_vacancy.dart'
    as _ih3q8lvb;
import 'package:campussphere_server/src/generated/student_profile.dart'
    as _inbskymf;
import 'package:campussphere_server/src/generated/tracking_status.dart'
    as _i50qxc1m;
import 'package:campussphere_server/src/generated/vacancy_status.dart'
    as _ij6p9c5v;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../endpoints/career_endpoint.dart' as _i4qgwokd;
import '../endpoints/opportunity_endpoint.dart' as _i0nkashn;
import '../endpoints/profile_endpoint.dart' as _i2cx2pww;
import '../endpoints/project_endpoint.dart' as _iemg8ri2;
import '../endpoints/team_up_endpoint.dart' as _i6t1oeu4;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'career': _i4qgwokd.CareerEndpoint()
        ..initialize(
          server,
          'career',
          null,
        ),
      'opportunity': _i0nkashn.OpportunityEndpoint()
        ..initialize(
          server,
          'opportunity',
          null,
        ),
      'profile': _i2cx2pww.ProfileEndpoint()
        ..initialize(
          server,
          'profile',
          null,
        ),
      'project': _iemg8ri2.ProjectEndpoint()
        ..initialize(
          server,
          'project',
          null,
        ),
      'teamUp': _i6t1oeu4.TeamUpEndpoint()
        ..initialize(
          server,
          'teamUp',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['career'] = _is.EndpointConnector(
      name: 'career',
      endpoint: endpoints['career']!,
      methodConnectors: {
        'setGoal': _is.MethodConnector(
          name: 'setGoal',
          params: {
            'trackKey': _is.ParameterDescription(
              name: 'trackKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['career'] as _i4qgwokd.CareerEndpoint).setGoal(
                    session,
                    params['trackKey'],
                  ),
        ),
        'assessment': _is.MethodConnector(
          name: 'assessment',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['career'] as _i4qgwokd.CareerEndpoint)
                  .assessment(session),
        ),
        'roadmap': _is.MethodConnector(
          name: 'roadmap',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['career'] as _i4qgwokd.CareerEndpoint)
                  .roadmap(session),
        ),
        'regenerateRoadmap': _is.MethodConnector(
          name: 'regenerateRoadmap',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['career'] as _i4qgwokd.CareerEndpoint)
                  .regenerateRoadmap(session),
        ),
        'setTaskDone': _is.MethodConnector(
          name: 'setTaskDone',
          params: {
            'taskId': _is.ParameterDescription(
              name: 'taskId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'done': _is.ParameterDescription(
              name: 'done',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['career'] as _i4qgwokd.CareerEndpoint).setTaskDone(
                    session,
                    params['taskId'],
                    params['done'],
                  ),
        ),
      },
    );
    connectors['opportunity'] = _is.EndpointConnector(
      name: 'opportunity',
      endpoint: endpoints['opportunity']!,
      methodConnectors: {
        'list': _is.MethodConnector(
          name: 'list',
          params: {
            'type': _is.ParameterDescription(
              name: 'type',
              type: _is.getType<_iykh4903.OpportunityType?>(),
              nullable: true,
            ),
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['opportunity'] as _i0nkashn.OpportunityEndpoint)
                      .list(
                        session,
                        params['type'],
                        params['query'],
                      ),
        ),
        'save': _is.MethodConnector(
          name: 'save',
          params: {
            'opportunityId': _is.ParameterDescription(
              name: 'opportunityId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['opportunity'] as _i0nkashn.OpportunityEndpoint)
                      .save(
                        session,
                        params['opportunityId'],
                      ),
        ),
        'unsave': _is.MethodConnector(
          name: 'unsave',
          params: {
            'opportunityId': _is.ParameterDescription(
              name: 'opportunityId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['opportunity'] as _i0nkashn.OpportunityEndpoint)
                      .unsave(
                        session,
                        params['opportunityId'],
                      ),
        ),
        'setStatus': _is.MethodConnector(
          name: 'setStatus',
          params: {
            'savedId': _is.ParameterDescription(
              name: 'savedId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_i50qxc1m.TrackingStatus>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['opportunity'] as _i0nkashn.OpportunityEndpoint)
                      .setStatus(
                        session,
                        params['savedId'],
                        params['status'],
                      ),
        ),
        'plan': _is.MethodConnector(
          name: 'plan',
          params: {
            'savedId': _is.ParameterDescription(
              name: 'savedId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['opportunity'] as _i0nkashn.OpportunityEndpoint)
                      .plan(
                        session,
                        params['savedId'],
                      ),
        ),
        'setPrepTaskDone': _is.MethodConnector(
          name: 'setPrepTaskDone',
          params: {
            'taskId': _is.ParameterDescription(
              name: 'taskId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'done': _is.ParameterDescription(
              name: 'done',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['opportunity'] as _i0nkashn.OpportunityEndpoint)
                      .setPrepTaskDone(
                        session,
                        params['taskId'],
                        params['done'],
                      ),
        ),
        'replan': _is.MethodConnector(
          name: 'replan',
          params: {
            'savedId': _is.ParameterDescription(
              name: 'savedId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['opportunity'] as _i0nkashn.OpportunityEndpoint)
                      .replan(
                        session,
                        params['savedId'],
                      ),
        ),
        'tracker': _is.MethodConnector(
          name: 'tracker',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['opportunity'] as _i0nkashn.OpportunityEndpoint)
                      .tracker(session),
        ),
      },
    );
    connectors['profile'] = _is.EndpointConnector(
      name: 'profile',
      endpoint: endpoints['profile']!,
      methodConnectors: {
        'me': _is.MethodConnector(
          name: 'me',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint).me(
                session,
              ),
        ),
        'save': _is.MethodConnector(
          name: 'save',
          params: {
            'input': _is.ParameterDescription(
              name: 'input',
              type: _is.getType<_inbskymf.StudentProfile>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['profile'] as _i2cx2pww.ProfileEndpoint).save(
                    session,
                    params['input'],
                  ),
        ),
        'view': _is.MethodConnector(
          name: 'view',
          params: {
            'profileId': _is.ParameterDescription(
              name: 'profileId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['profile'] as _i2cx2pww.ProfileEndpoint).view(
                    session,
                    params['profileId'],
                  ),
        ),
        'careerTracks': _is.MethodConnector(
          name: 'careerTracks',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .careerTracks(session),
        ),
        'skillCatalog': _is.MethodConnector(
          name: 'skillCatalog',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .skillCatalog(session),
        ),
        'deleteMyData': _is.MethodConnector(
          name: 'deleteMyData',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .deleteMyData(session),
        ),
      },
    );
    connectors['project'] = _is.EndpointConnector(
      name: 'project',
      endpoint: endpoints['project']!,
      methodConnectors: {
        'feed': _is.MethodConnector(
          name: 'feed',
          params: {
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['project'] as _iemg8ri2.ProjectEndpoint).feed(
                    session,
                    params['category'],
                    params['query'],
                  ),
        ),
        'detail': _is.MethodConnector(
          name: 'detail',
          params: {
            'projectId': _is.ParameterDescription(
              name: 'projectId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['project'] as _iemg8ri2.ProjectEndpoint).detail(
                    session,
                    params['projectId'],
                  ),
        ),
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'input': _is.ParameterDescription(
              name: 'input',
              type: _is.getType<_ivetpjab.Project>(),
              nullable: false,
            ),
            'vacancies': _is.ParameterDescription(
              name: 'vacancies',
              type: _is.getType<List<_ih3q8lvb.ProjectVacancy>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['project'] as _iemg8ri2.ProjectEndpoint).create(
                    session,
                    params['input'],
                    params['vacancies'],
                  ),
        ),
        'toggleLike': _is.MethodConnector(
          name: 'toggleLike',
          params: {
            'projectId': _is.ParameterDescription(
              name: 'projectId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['project'] as _iemg8ri2.ProjectEndpoint)
                  .toggleLike(
                    session,
                    params['projectId'],
                  ),
        ),
        'toggleBookmark': _is.MethodConnector(
          name: 'toggleBookmark',
          params: {
            'projectId': _is.ParameterDescription(
              name: 'projectId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['project'] as _iemg8ri2.ProjectEndpoint)
                  .toggleBookmark(
                    session,
                    params['projectId'],
                  ),
        ),
        'addComment': _is.MethodConnector(
          name: 'addComment',
          params: {
            'projectId': _is.ParameterDescription(
              name: 'projectId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'text': _is.ParameterDescription(
              name: 'text',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['project'] as _iemg8ri2.ProjectEndpoint)
                  .addComment(
                    session,
                    params['projectId'],
                    params['text'],
                  ),
        ),
        'bookmarks': _is.MethodConnector(
          name: 'bookmarks',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['project'] as _iemg8ri2.ProjectEndpoint)
                  .bookmarks(session),
        ),
      },
    );
    connectors['teamUp'] = _is.EndpointConnector(
      name: 'teamUp',
      endpoint: endpoints['teamUp']!,
      methodConnectors: {
        'openRoles': _is.MethodConnector(
          name: 'openRoles',
          params: {
            'skill': _is.ParameterDescription(
              name: 'skill',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['teamUp'] as _i6t1oeu4.TeamUpEndpoint).openRoles(
                    session,
                    params['skill'],
                  ),
        ),
        'addVacancy': _is.MethodConnector(
          name: 'addVacancy',
          params: {
            'v': _is.ParameterDescription(
              name: 'v',
              type: _is.getType<_ih3q8lvb.ProjectVacancy>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['teamUp'] as _i6t1oeu4.TeamUpEndpoint).addVacancy(
                    session,
                    params['v'],
                  ),
        ),
        'setVacancyStatus': _is.MethodConnector(
          name: 'setVacancyStatus',
          params: {
            'vacancyId': _is.ParameterDescription(
              name: 'vacancyId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_ij6p9c5v.VacancyStatus>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['teamUp'] as _i6t1oeu4.TeamUpEndpoint)
                  .setVacancyStatus(
                    session,
                    params['vacancyId'],
                    params['status'],
                  ),
        ),
        'apply': _is.MethodConnector(
          name: 'apply',
          params: {
            'vacancyId': _is.ParameterDescription(
              name: 'vacancyId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'message': _is.ParameterDescription(
              name: 'message',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'portfolioUrl': _is.ParameterDescription(
              name: 'portfolioUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['teamUp'] as _i6t1oeu4.TeamUpEndpoint).apply(
                    session,
                    params['vacancyId'],
                    params['message'],
                    params['portfolioUrl'],
                  ),
        ),
        'myApplications': _is.MethodConnector(
          name: 'myApplications',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['teamUp'] as _i6t1oeu4.TeamUpEndpoint)
                  .myApplications(session),
        ),
        'incomingApplications': _is.MethodConnector(
          name: 'incomingApplications',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['teamUp'] as _i6t1oeu4.TeamUpEndpoint)
                  .incomingApplications(session),
        ),
        'decide': _is.MethodConnector(
          name: 'decide',
          params: {
            'applicationId': _is.ParameterDescription(
              name: 'applicationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'accept': _is.ParameterDescription(
              name: 'accept',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['teamUp'] as _i6t1oeu4.TeamUpEndpoint).decide(
                    session,
                    params['applicationId'],
                    params['accept'],
                  ),
        ),
        'simulateSampleOwnerDecision': _is.MethodConnector(
          name: 'simulateSampleOwnerDecision',
          params: {
            'applicationId': _is.ParameterDescription(
              name: 'applicationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'accept': _is.ParameterDescription(
              name: 'accept',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['teamUp'] as _i6t1oeu4.TeamUpEndpoint)
                  .simulateSampleOwnerDecision(
                    session,
                    params['applicationId'],
                    params['accept'],
                  ),
        ),
        'addContributionSummary': _is.MethodConnector(
          name: 'addContributionSummary',
          params: {
            'contributionId': _is.ParameterDescription(
              name: 'contributionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'summary': _is.ParameterDescription(
              name: 'summary',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['teamUp'] as _i6t1oeu4.TeamUpEndpoint)
                  .addContributionSummary(
                    session,
                    params['contributionId'],
                    params['summary'],
                  ),
        ),
        'confirmContribution': _is.MethodConnector(
          name: 'confirmContribution',
          params: {
            'contributionId': _is.ParameterDescription(
              name: 'contributionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['teamUp'] as _i6t1oeu4.TeamUpEndpoint)
                  .confirmContribution(
                    session,
                    params['contributionId'],
                  ),
        ),
      },
    );
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeEndpoints(server);
  }
}
