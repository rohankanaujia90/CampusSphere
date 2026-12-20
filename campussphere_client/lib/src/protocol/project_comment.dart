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

abstract class ProjectComment
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProjectComment._({
    this.id,
    required this.projectId,
    required this.profileId,
    required this.authorName,
    required this.text,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory ProjectComment({
    int? id,
    required int projectId,
    required int profileId,
    required String authorName,
    required String text,
    DateTime? createdAt,
  }) = _ProjectCommentImpl;

  factory ProjectComment.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProjectComment(
      id: jsonSerialization['id'] as int?,
      projectId: jsonSerialization['projectId'] as int,
      profileId: jsonSerialization['profileId'] as int,
      authorName: jsonSerialization['authorName'] as String,
      text: jsonSerialization['text'] as String,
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

  String authorName;

  String text;

  DateTime createdAt;

  /// Returns a shallow copy of this [ProjectComment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProjectComment copyWith({
    int? id,
    int? projectId,
    int? profileId,
    String? authorName,
    String? text,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProjectComment',
      if (id != null) 'id': id,
      'projectId': projectId,
      'profileId': profileId,
      'authorName': authorName,
      'text': text,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProjectComment',
      if (id != null) 'id': id,
      'projectId': projectId,
      'profileId': profileId,
      'authorName': authorName,
      'text': text,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProjectCommentImpl extends ProjectComment {
  _ProjectCommentImpl({
    int? id,
    required int projectId,
    required int profileId,
    required String authorName,
    required String text,
    DateTime? createdAt,
  }) : super._(
         id: id,
         projectId: projectId,
         profileId: profileId,
         authorName: authorName,
         text: text,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ProjectComment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProjectComment copyWith({
    Object? id = _Undefined,
    int? projectId,
    int? profileId,
    String? authorName,
    String? text,
    DateTime? createdAt,
  }) {
    return ProjectComment(
      id: id is int? ? id : this.id,
      projectId: projectId ?? this.projectId,
      profileId: profileId ?? this.profileId,
      authorName: authorName ?? this.authorName,
      text: text ?? this.text,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
