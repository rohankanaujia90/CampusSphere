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

/// One step of a Deadline Intelligence preparation plan.
abstract class PreparationTask
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PreparationTask._({
    this.id,
    required this.savedOpportunityId,
    required this.kind,
    required this.title,
    required this.sortOrder,
    required this.dueDate,
    bool? completed,
    this.completedAt,
  }) : completed = completed ?? false;

  factory PreparationTask({
    int? id,
    required int savedOpportunityId,
    required String kind,
    required String title,
    required int sortOrder,
    required DateTime dueDate,
    bool? completed,
    DateTime? completedAt,
  }) = _PreparationTaskImpl;

  factory PreparationTask.fromJson(Map<String, dynamic> jsonSerialization) {
    return PreparationTask(
      id: jsonSerialization['id'] as int?,
      savedOpportunityId: jsonSerialization['savedOpportunityId'] as int,
      kind: jsonSerialization['kind'] as String,
      title: jsonSerialization['title'] as String,
      sortOrder: jsonSerialization['sortOrder'] as int,
      dueDate: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['dueDate'],
      ),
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

  int savedOpportunityId;

  /// planning, registration, prototype, testing, docs, demo or submit.
  String kind;

  String title;

  int sortOrder;

  DateTime dueDate;

  bool completed;

  DateTime? completedAt;

  /// Returns a shallow copy of this [PreparationTask]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PreparationTask copyWith({
    int? id,
    int? savedOpportunityId,
    String? kind,
    String? title,
    int? sortOrder,
    DateTime? dueDate,
    bool? completed,
    DateTime? completedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PreparationTask',
      if (id != null) 'id': id,
      'savedOpportunityId': savedOpportunityId,
      'kind': kind,
      'title': title,
      'sortOrder': sortOrder,
      'dueDate': dueDate.toJson(),
      'completed': completed,
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PreparationTask',
      if (id != null) 'id': id,
      'savedOpportunityId': savedOpportunityId,
      'kind': kind,
      'title': title,
      'sortOrder': sortOrder,
      'dueDate': dueDate.toJson(),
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

class _PreparationTaskImpl extends PreparationTask {
  _PreparationTaskImpl({
    int? id,
    required int savedOpportunityId,
    required String kind,
    required String title,
    required int sortOrder,
    required DateTime dueDate,
    bool? completed,
    DateTime? completedAt,
  }) : super._(
         id: id,
         savedOpportunityId: savedOpportunityId,
         kind: kind,
         title: title,
         sortOrder: sortOrder,
         dueDate: dueDate,
         completed: completed,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [PreparationTask]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PreparationTask copyWith({
    Object? id = _Undefined,
    int? savedOpportunityId,
    String? kind,
    String? title,
    int? sortOrder,
    DateTime? dueDate,
    bool? completed,
    Object? completedAt = _Undefined,
  }) {
    return PreparationTask(
      id: id is int? ? id : this.id,
      savedOpportunityId: savedOpportunityId ?? this.savedOpportunityId,
      kind: kind ?? this.kind,
      title: title ?? this.title,
      sortOrder: sortOrder ?? this.sortOrder,
      dueDate: dueDate ?? this.dueDate,
      completed: completed ?? this.completed,
      completedAt: completedAt is DateTime? ? completedAt : this.completedAt,
    );
  }
}
