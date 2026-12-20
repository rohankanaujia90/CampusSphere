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
import 'vacancy_status.dart' as _ixmsapj4;

/// An open role on a project (TeamUp).
abstract class ProjectVacancy
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProjectVacancy._({
    this.id,
    required this.projectId,
    required this.role,
    required this.responsibilities,
    required this.requiredSkills,
    required this.niceToHaveSkills,
    int? hoursPerWeek,
    int? durationWeeks,
    bool? openToLearners,
    _ixmsapj4.VacancyStatus? status,
    DateTime? createdAt,
  }) : hoursPerWeek = hoursPerWeek ?? 5,
       durationWeeks = durationWeeks ?? 8,
       openToLearners = openToLearners ?? true,
       status = status ?? _ixmsapj4.VacancyStatus.open,
       createdAt = createdAt ?? DateTime.now();

  factory ProjectVacancy({
    int? id,
    required int projectId,
    required String role,
    required String responsibilities,
    required List<String> requiredSkills,
    required List<String> niceToHaveSkills,
    int? hoursPerWeek,
    int? durationWeeks,
    bool? openToLearners,
    _ixmsapj4.VacancyStatus? status,
    DateTime? createdAt,
  }) = _ProjectVacancyImpl;

  factory ProjectVacancy.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProjectVacancy(
      id: jsonSerialization['id'] as int?,
      projectId: jsonSerialization['projectId'] as int,
      role: jsonSerialization['role'] as String,
      responsibilities: jsonSerialization['responsibilities'] as String,
      requiredSkills: _i032x98e.Protocol().deserialize<List<String>>(
        jsonSerialization['requiredSkills'],
      ),
      niceToHaveSkills: _i032x98e.Protocol().deserialize<List<String>>(
        jsonSerialization['niceToHaveSkills'],
      ),
      hoursPerWeek: jsonSerialization['hoursPerWeek'] as int?,
      durationWeeks: jsonSerialization['durationWeeks'] as int?,
      openToLearners: jsonSerialization['openToLearners'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['openToLearners'],
            ),
      status: jsonSerialization['status'] == null
          ? null
          : _ixmsapj4.VacancyStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int projectId;

  /// e.g. "Flutter developer", "UI/UX designer".
  String role;

  String responsibilities;

  List<String> requiredSkills;

  List<String> niceToHaveSkills;

  int hoursPerWeek;

  int durationWeeks;

  /// Whether students still learning the required skills are welcome.
  bool openToLearners;

  _ixmsapj4.VacancyStatus status;

  DateTime createdAt;

  /// Returns a shallow copy of this [ProjectVacancy]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProjectVacancy copyWith({
    int? id,
    int? projectId,
    String? role,
    String? responsibilities,
    List<String>? requiredSkills,
    List<String>? niceToHaveSkills,
    int? hoursPerWeek,
    int? durationWeeks,
    bool? openToLearners,
    _ixmsapj4.VacancyStatus? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProjectVacancy',
      if (id != null) 'id': id,
      'projectId': projectId,
      'role': role,
      'responsibilities': responsibilities,
      'requiredSkills': requiredSkills.toJson(),
      'niceToHaveSkills': niceToHaveSkills.toJson(),
      'hoursPerWeek': hoursPerWeek,
      'durationWeeks': durationWeeks,
      'openToLearners': openToLearners,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProjectVacancy',
      if (id != null) 'id': id,
      'projectId': projectId,
      'role': role,
      'responsibilities': responsibilities,
      'requiredSkills': requiredSkills.toJson(),
      'niceToHaveSkills': niceToHaveSkills.toJson(),
      'hoursPerWeek': hoursPerWeek,
      'durationWeeks': durationWeeks,
      'openToLearners': openToLearners,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProjectVacancyImpl extends ProjectVacancy {
  _ProjectVacancyImpl({
    int? id,
    required int projectId,
    required String role,
    required String responsibilities,
    required List<String> requiredSkills,
    required List<String> niceToHaveSkills,
    int? hoursPerWeek,
    int? durationWeeks,
    bool? openToLearners,
    _ixmsapj4.VacancyStatus? status,
    DateTime? createdAt,
  }) : super._(
         id: id,
         projectId: projectId,
         role: role,
         responsibilities: responsibilities,
         requiredSkills: requiredSkills,
         niceToHaveSkills: niceToHaveSkills,
         hoursPerWeek: hoursPerWeek,
         durationWeeks: durationWeeks,
         openToLearners: openToLearners,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ProjectVacancy]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProjectVacancy copyWith({
    Object? id = _Undefined,
    int? projectId,
    String? role,
    String? responsibilities,
    List<String>? requiredSkills,
    List<String>? niceToHaveSkills,
    int? hoursPerWeek,
    int? durationWeeks,
    bool? openToLearners,
    _ixmsapj4.VacancyStatus? status,
    DateTime? createdAt,
  }) {
    return ProjectVacancy(
      id: id is int? ? id : this.id,
      projectId: projectId ?? this.projectId,
      role: role ?? this.role,
      responsibilities: responsibilities ?? this.responsibilities,
      requiredSkills:
          requiredSkills ?? this.requiredSkills.map((e0) => e0).toList(),
      niceToHaveSkills:
          niceToHaveSkills ?? this.niceToHaveSkills.map((e0) => e0).toList(),
      hoursPerWeek: hoursPerWeek ?? this.hoursPerWeek,
      durationWeeks: durationWeeks ?? this.durationWeeks,
      openToLearners: openToLearners ?? this.openToLearners,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
