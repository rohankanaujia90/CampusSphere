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

/// A student's role on a project. Created when an owner accepts an
/// application, so the membership itself is owner-confirmed. The student can
/// add a [summary] of what they built, which the owner then confirms.
abstract class ProjectContribution
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProjectContribution._({
    this.id,
    required this.projectId,
    required this.profileId,
    required this.role,
    required this.skills,
    this.summary,
    bool? summaryConfirmed,
    DateTime? createdAt,
  }) : summaryConfirmed = summaryConfirmed ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory ProjectContribution({
    int? id,
    required int projectId,
    required int profileId,
    required String role,
    required List<String> skills,
    String? summary,
    bool? summaryConfirmed,
    DateTime? createdAt,
  }) = _ProjectContributionImpl;

  factory ProjectContribution.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProjectContribution(
      id: jsonSerialization['id'] as int?,
      projectId: jsonSerialization['projectId'] as int,
      profileId: jsonSerialization['profileId'] as int,
      role: jsonSerialization['role'] as String,
      skills: _i032x98e.Protocol().deserialize<List<String>>(
        jsonSerialization['skills'],
      ),
      summary: jsonSerialization['summary'] as String?,
      summaryConfirmed: jsonSerialization['summaryConfirmed'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['summaryConfirmed'],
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

  int profileId;

  String role;

  /// Skills exercised in this role (copied from the vacancy).
  List<String> skills;

  String? summary;

  /// True once the project owner has confirmed [summary].
  bool summaryConfirmed;

  DateTime createdAt;

  /// Returns a shallow copy of this [ProjectContribution]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProjectContribution copyWith({
    int? id,
    int? projectId,
    int? profileId,
    String? role,
    List<String>? skills,
    String? summary,
    bool? summaryConfirmed,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProjectContribution',
      if (id != null) 'id': id,
      'projectId': projectId,
      'profileId': profileId,
      'role': role,
      'skills': skills.toJson(),
      if (summary != null) 'summary': summary,
      'summaryConfirmed': summaryConfirmed,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProjectContribution',
      if (id != null) 'id': id,
      'projectId': projectId,
      'profileId': profileId,
      'role': role,
      'skills': skills.toJson(),
      if (summary != null) 'summary': summary,
      'summaryConfirmed': summaryConfirmed,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProjectContributionImpl extends ProjectContribution {
  _ProjectContributionImpl({
    int? id,
    required int projectId,
    required int profileId,
    required String role,
    required List<String> skills,
    String? summary,
    bool? summaryConfirmed,
    DateTime? createdAt,
  }) : super._(
         id: id,
         projectId: projectId,
         profileId: profileId,
         role: role,
         skills: skills,
         summary: summary,
         summaryConfirmed: summaryConfirmed,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ProjectContribution]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProjectContribution copyWith({
    Object? id = _Undefined,
    int? projectId,
    int? profileId,
    String? role,
    List<String>? skills,
    Object? summary = _Undefined,
    bool? summaryConfirmed,
    DateTime? createdAt,
  }) {
    return ProjectContribution(
      id: id is int? ? id : this.id,
      projectId: projectId ?? this.projectId,
      profileId: profileId ?? this.profileId,
      role: role ?? this.role,
      skills: skills ?? this.skills.map((e0) => e0).toList(),
      summary: summary is String? ? summary : this.summary,
      summaryConfirmed: summaryConfirmed ?? this.summaryConfirmed,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
