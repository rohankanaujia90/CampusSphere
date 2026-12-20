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

/// One item of a student's CareerCompass roadmap.
abstract class RoadmapTask
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoadmapTask._({
    this.id,
    required this.profileId,
    required this.trackKey,
    required this.categoryKey,
    required this.criterionKey,
    required this.title,
    required this.detail,
    required this.dayIndex,
    required this.estimatedMinutes,
    String? kind,
    bool? completed,
    this.completedAt,
  }) : kind = kind ?? 'learn',
       completed = completed ?? false;

  factory RoadmapTask({
    int? id,
    required int profileId,
    required String trackKey,
    required String categoryKey,
    required String criterionKey,
    required String title,
    required String detail,
    required int dayIndex,
    required int estimatedMinutes,
    String? kind,
    bool? completed,
    DateTime? completedAt,
  }) = _RoadmapTaskImpl;

  factory RoadmapTask.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoadmapTask(
      id: jsonSerialization['id'] as int?,
      profileId: jsonSerialization['profileId'] as int,
      trackKey: jsonSerialization['trackKey'] as String,
      categoryKey: jsonSerialization['categoryKey'] as String,
      criterionKey: jsonSerialization['criterionKey'] as String,
      title: jsonSerialization['title'] as String,
      detail: jsonSerialization['detail'] as String,
      dayIndex: jsonSerialization['dayIndex'] as int,
      estimatedMinutes: jsonSerialization['estimatedMinutes'] as int,
      kind: jsonSerialization['kind'] as String?,
      completed: jsonSerialization['completed'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['completed']),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int profileId;

  String trackKey;

  /// Key of the skill category this task builds, e.g. "dsa".
  String categoryKey;

  /// Key of the rubric criterion this task satisfies when completed.
  String criterionKey;

  String title;

  String detail;

  /// Day of the roadmap (0 = first day) the task is scheduled for.
  int dayIndex;

  int estimatedMinutes;

  /// "learn" for study tasks, "build" for tasks done on a real project.
  String kind;

  bool completed;

  DateTime? completedAt;

  /// Returns a shallow copy of this [RoadmapTask]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoadmapTask copyWith({
    int? id,
    int? profileId,
    String? trackKey,
    String? categoryKey,
    String? criterionKey,
    String? title,
    String? detail,
    int? dayIndex,
    int? estimatedMinutes,
    String? kind,
    bool? completed,
    DateTime? completedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoadmapTask',
      if (id != null) 'id': id,
      'profileId': profileId,
      'trackKey': trackKey,
      'categoryKey': categoryKey,
      'criterionKey': criterionKey,
      'title': title,
      'detail': detail,
      'dayIndex': dayIndex,
      'estimatedMinutes': estimatedMinutes,
      'kind': kind,
      'completed': completed,
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoadmapTask',
      if (id != null) 'id': id,
      'profileId': profileId,
      'trackKey': trackKey,
      'categoryKey': categoryKey,
      'criterionKey': criterionKey,
      'title': title,
      'detail': detail,
      'dayIndex': dayIndex,
      'estimatedMinutes': estimatedMinutes,
      'kind': kind,
      'completed': completed,
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoadmapTaskImpl extends RoadmapTask {
  _RoadmapTaskImpl({
    int? id,
    required int profileId,
    required String trackKey,
    required String categoryKey,
    required String criterionKey,
    required String title,
    required String detail,
    required int dayIndex,
    required int estimatedMinutes,
    String? kind,
    bool? completed,
    DateTime? completedAt,
  }) : super._(
         id: id,
         profileId: profileId,
         trackKey: trackKey,
         categoryKey: categoryKey,
         criterionKey: criterionKey,
         title: title,
         detail: detail,
         dayIndex: dayIndex,
         estimatedMinutes: estimatedMinutes,
         kind: kind,
         completed: completed,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [RoadmapTask]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoadmapTask copyWith({
    Object? id = _Undefined,
    int? profileId,
    String? trackKey,
    String? categoryKey,
    String? criterionKey,
    String? title,
    String? detail,
    int? dayIndex,
    int? estimatedMinutes,
    String? kind,
    bool? completed,
    Object? completedAt = _Undefined,
  }) {
    return RoadmapTask(
      id: id is int? ? id : this.id,
      profileId: profileId ?? this.profileId,
      trackKey: trackKey ?? this.trackKey,
      categoryKey: categoryKey ?? this.categoryKey,
      criterionKey: criterionKey ?? this.criterionKey,
      title: title ?? this.title,
      detail: detail ?? this.detail,
      dayIndex: dayIndex ?? this.dayIndex,
      estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
      kind: kind ?? this.kind,
      completed: completed ?? this.completed,
      completedAt: completedAt is DateTime? ? completedAt : this.completedAt,
    );
  }
}
