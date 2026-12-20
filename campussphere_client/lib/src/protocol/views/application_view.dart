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
import 'package:campussphere_client/src/protocol/protocol.dart' as _i032x98e;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../collaboration_application.dart' as _ibid5nes;
import '../views/match_result.dart' as _ivbjjhrv;

abstract class ApplicationView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ApplicationView._({
    required this.application,
    required this.vacancyRole,
    required this.projectId,
    required this.projectTitle,
    required this.projectIsSample,
    required this.applicantName,
    required this.applicantYear,
    required this.applicantSkills,
    required this.match,
  });

  factory ApplicationView({
    required _ibid5nes.CollaborationApplication application,
    required String vacancyRole,
    required int projectId,
    required String projectTitle,
    required bool projectIsSample,
    required String applicantName,
    required int applicantYear,
    required List<String> applicantSkills,
    required _ivbjjhrv.MatchResult match,
  }) = _ApplicationViewImpl;

  factory ApplicationView.fromJson(Map<String, dynamic> jsonSerialization) {
    return ApplicationView(
      application: _i032x98e.Protocol()
          .deserialize<_ibid5nes.CollaborationApplication>(
            jsonSerialization['application'],
          ),
      vacancyRole: jsonSerialization['vacancyRole'] as String,
      projectId: jsonSerialization['projectId'] as int,
      projectTitle: jsonSerialization['projectTitle'] as String,
      projectIsSample: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['projectIsSample'],
      ),
      applicantName: jsonSerialization['applicantName'] as String,
      applicantYear: jsonSerialization['applicantYear'] as int,
      applicantSkills: _i032x98e.Protocol().deserialize<List<String>>(
        jsonSerialization['applicantSkills'],
      ),
      match: _i032x98e.Protocol().deserialize<_ivbjjhrv.MatchResult>(
        jsonSerialization['match'],
      ),
    );
  }

  _ibid5nes.CollaborationApplication application;

  String vacancyRole;

  int projectId;

  String projectTitle;

  bool projectIsSample;

  String applicantName;

  int applicantYear;

  List<String> applicantSkills;

  _ivbjjhrv.MatchResult match;

  /// Returns a shallow copy of this [ApplicationView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ApplicationView copyWith({
    _ibid5nes.CollaborationApplication? application,
    String? vacancyRole,
    int? projectId,
    String? projectTitle,
    bool? projectIsSample,
    String? applicantName,
    int? applicantYear,
    List<String>? applicantSkills,
    _ivbjjhrv.MatchResult? match,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ApplicationView',
      'application': application.toJson(),
      'vacancyRole': vacancyRole,
      'projectId': projectId,
      'projectTitle': projectTitle,
      'projectIsSample': projectIsSample,
      'applicantName': applicantName,
      'applicantYear': applicantYear,
      'applicantSkills': applicantSkills.toJson(),
      'match': match.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ApplicationView',
      'application': application.toJsonForProtocol(),
      'vacancyRole': vacancyRole,
      'projectId': projectId,
      'projectTitle': projectTitle,
      'projectIsSample': projectIsSample,
      'applicantName': applicantName,
      'applicantYear': applicantYear,
      'applicantSkills': applicantSkills.toJson(),
      'match': match.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ApplicationViewImpl extends ApplicationView {
  _ApplicationViewImpl({
    required _ibid5nes.CollaborationApplication application,
    required String vacancyRole,
    required int projectId,
    required String projectTitle,
    required bool projectIsSample,
    required String applicantName,
    required int applicantYear,
    required List<String> applicantSkills,
    required _ivbjjhrv.MatchResult match,
  }) : super._(
         application: application,
         vacancyRole: vacancyRole,
         projectId: projectId,
         projectTitle: projectTitle,
         projectIsSample: projectIsSample,
         applicantName: applicantName,
         applicantYear: applicantYear,
         applicantSkills: applicantSkills,
         match: match,
       );

  /// Returns a shallow copy of this [ApplicationView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ApplicationView copyWith({
    _ibid5nes.CollaborationApplication? application,
    String? vacancyRole,
    int? projectId,
    String? projectTitle,
    bool? projectIsSample,
    String? applicantName,
    int? applicantYear,
    List<String>? applicantSkills,
    _ivbjjhrv.MatchResult? match,
  }) {
    return ApplicationView(
      application: application ?? this.application.copyWith(),
      vacancyRole: vacancyRole ?? this.vacancyRole,
      projectId: projectId ?? this.projectId,
      projectTitle: projectTitle ?? this.projectTitle,
      projectIsSample: projectIsSample ?? this.projectIsSample,
      applicantName: applicantName ?? this.applicantName,
      applicantYear: applicantYear ?? this.applicantYear,
      applicantSkills:
          applicantSkills ?? this.applicantSkills.map((e0) => e0).toList(),
      match: match ?? this.match.copyWith(),
    );
  }
}
