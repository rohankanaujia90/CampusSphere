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
import '../application_status.dart' as _ilqoj7zo;
import '../project_vacancy.dart' as _i9peuvqv;
import '../views/match_result.dart' as _ivbjjhrv;

abstract class VacancyView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  VacancyView._({
    required this.vacancy,
    required this.projectTitle,
    required this.projectCategory,
    required this.projectIsSample,
    required this.ownerName,
    required this.isMine,
    required this.applicantCount,
    this.myApplicationStatus,
    required this.match,
  });

  factory VacancyView({
    required _i9peuvqv.ProjectVacancy vacancy,
    required String projectTitle,
    required String projectCategory,
    required bool projectIsSample,
    required String ownerName,
    required bool isMine,
    required int applicantCount,
    _ilqoj7zo.ApplicationStatus? myApplicationStatus,
    required _ivbjjhrv.MatchResult match,
  }) = _VacancyViewImpl;

  factory VacancyView.fromJson(Map<String, dynamic> jsonSerialization) {
    return VacancyView(
      vacancy: _i032x98e.Protocol().deserialize<_i9peuvqv.ProjectVacancy>(
        jsonSerialization['vacancy'],
      ),
      projectTitle: jsonSerialization['projectTitle'] as String,
      projectCategory: jsonSerialization['projectCategory'] as String,
      projectIsSample: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['projectIsSample'],
      ),
      ownerName: jsonSerialization['ownerName'] as String,
      isMine: _isc.BoolJsonExtension.fromJson(jsonSerialization['isMine']),
      applicantCount: jsonSerialization['applicantCount'] as int,
      myApplicationStatus: jsonSerialization['myApplicationStatus'] == null
          ? null
          : _ilqoj7zo.ApplicationStatus.fromJson(
              (jsonSerialization['myApplicationStatus'] as String),
            ),
      match: _i032x98e.Protocol().deserialize<_ivbjjhrv.MatchResult>(
        jsonSerialization['match'],
      ),
    );
  }

  _i9peuvqv.ProjectVacancy vacancy;

  String projectTitle;

  String projectCategory;

  bool projectIsSample;

  String ownerName;

  bool isMine;

  int applicantCount;

  _ilqoj7zo.ApplicationStatus? myApplicationStatus;

  _ivbjjhrv.MatchResult match;

  /// Returns a shallow copy of this [VacancyView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  VacancyView copyWith({
    _i9peuvqv.ProjectVacancy? vacancy,
    String? projectTitle,
    String? projectCategory,
    bool? projectIsSample,
    String? ownerName,
    bool? isMine,
    int? applicantCount,
    _ilqoj7zo.ApplicationStatus? myApplicationStatus,
    _ivbjjhrv.MatchResult? match,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VacancyView',
      'vacancy': vacancy.toJson(),
      'projectTitle': projectTitle,
      'projectCategory': projectCategory,
      'projectIsSample': projectIsSample,
      'ownerName': ownerName,
      'isMine': isMine,
      'applicantCount': applicantCount,
      if (myApplicationStatus != null)
        'myApplicationStatus': myApplicationStatus?.toJson(),
      'match': match.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VacancyView',
      'vacancy': vacancy.toJsonForProtocol(),
      'projectTitle': projectTitle,
      'projectCategory': projectCategory,
      'projectIsSample': projectIsSample,
      'ownerName': ownerName,
      'isMine': isMine,
      'applicantCount': applicantCount,
      if (myApplicationStatus != null)
        'myApplicationStatus': myApplicationStatus?.toJson(),
      'match': match.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VacancyViewImpl extends VacancyView {
  _VacancyViewImpl({
    required _i9peuvqv.ProjectVacancy vacancy,
    required String projectTitle,
    required String projectCategory,
    required bool projectIsSample,
    required String ownerName,
    required bool isMine,
    required int applicantCount,
    _ilqoj7zo.ApplicationStatus? myApplicationStatus,
    required _ivbjjhrv.MatchResult match,
  }) : super._(
         vacancy: vacancy,
         projectTitle: projectTitle,
         projectCategory: projectCategory,
         projectIsSample: projectIsSample,
         ownerName: ownerName,
         isMine: isMine,
         applicantCount: applicantCount,
         myApplicationStatus: myApplicationStatus,
         match: match,
       );

  /// Returns a shallow copy of this [VacancyView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  VacancyView copyWith({
    _i9peuvqv.ProjectVacancy? vacancy,
    String? projectTitle,
    String? projectCategory,
    bool? projectIsSample,
    String? ownerName,
    bool? isMine,
    int? applicantCount,
    Object? myApplicationStatus = _Undefined,
    _ivbjjhrv.MatchResult? match,
  }) {
    return VacancyView(
      vacancy: vacancy ?? this.vacancy.copyWith(),
      projectTitle: projectTitle ?? this.projectTitle,
      projectCategory: projectCategory ?? this.projectCategory,
      projectIsSample: projectIsSample ?? this.projectIsSample,
      ownerName: ownerName ?? this.ownerName,
      isMine: isMine ?? this.isMine,
      applicantCount: applicantCount ?? this.applicantCount,
      myApplicationStatus: myApplicationStatus is _ilqoj7zo.ApplicationStatus?
          ? myApplicationStatus
          : this.myApplicationStatus,
      match: match ?? this.match.copyWith(),
    );
  }
}
