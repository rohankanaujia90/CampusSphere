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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class ProjectLike
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProjectLike._({
    this.id,
    required this.projectId,
    required this.profileId,
  });

  factory ProjectLike({
    int? id,
    required int projectId,
    required int profileId,
  }) = _ProjectLikeImpl;

  factory ProjectLike.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProjectLike(
      id: jsonSerialization['id'] as int?,
      projectId: jsonSerialization['projectId'] as int,
      profileId: jsonSerialization['profileId'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int projectId;

  int profileId;

  /// Returns a shallow copy of this [ProjectLike]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProjectLike copyWith({
    int? id,
    int? projectId,
    int? profileId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProjectLike',
      if (id != null) 'id': id,
      'projectId': projectId,
      'profileId': profileId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProjectLike',
      if (id != null) 'id': id,
      'projectId': projectId,
      'profileId': profileId,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProjectLikeImpl extends ProjectLike {
  _ProjectLikeImpl({
    int? id,
    required int projectId,
    required int profileId,
  }) : super._(
         id: id,
         projectId: projectId,
         profileId: profileId,
       );

  /// Returns a shallow copy of this [ProjectLike]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProjectLike copyWith({
    Object? id = _Undefined,
    int? projectId,
    int? profileId,
  }) {
    return ProjectLike(
      id: id is int? ? id : this.id,
      projectId: projectId ?? this.projectId,
      profileId: profileId ?? this.profileId,
    );
  }
}
