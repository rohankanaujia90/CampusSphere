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
import 'package:serverpod/serverpod.dart' as _is;

/// One item of a student's CareerCompass roadmap.
abstract class RoadmapTask
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _is.BoolJsonExtension.fromJson(jsonSerialization['completed']),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
    );
  }

  static final t = RoadmapTaskTable();

  static const db = RoadmapTaskRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RoadmapTask]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static RoadmapTaskInclude include() {
    return RoadmapTaskInclude._();
  }

  static RoadmapTaskIncludeList includeList({
    _is.WhereExpressionBuilder<RoadmapTaskTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoadmapTaskTable>? orderBy,
    _is.OrderByListBuilder<RoadmapTaskTable>? orderByList,
    RoadmapTaskInclude? include,
  }) {
    return RoadmapTaskIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RoadmapTask.t),
      orderByList: orderByList?.call(RoadmapTask.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class RoadmapTaskUpdateTable extends _is.UpdateTable<RoadmapTaskTable> {
  RoadmapTaskUpdateTable(super.table);

  _is.ColumnValue<int, int> profileId(int value) => _is.ColumnValue(
    table.profileId,
    value,
  );

  _is.ColumnValue<String, String> trackKey(String value) => _is.ColumnValue(
    table.trackKey,
    value,
  );

  _is.ColumnValue<String, String> categoryKey(String value) => _is.ColumnValue(
    table.categoryKey,
    value,
  );

  _is.ColumnValue<String, String> criterionKey(String value) => _is.ColumnValue(
    table.criterionKey,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> detail(String value) => _is.ColumnValue(
    table.detail,
    value,
  );

  _is.ColumnValue<int, int> dayIndex(int value) => _is.ColumnValue(
    table.dayIndex,
    value,
  );

  _is.ColumnValue<int, int> estimatedMinutes(int value) => _is.ColumnValue(
    table.estimatedMinutes,
    value,
  );

  _is.ColumnValue<String, String> kind(String value) => _is.ColumnValue(
    table.kind,
    value,
  );

  _is.ColumnValue<bool, bool> completed(bool value) => _is.ColumnValue(
    table.completed,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> completedAt(DateTime? value) =>
      _is.ColumnValue(
        table.completedAt,
        value,
      );
}

class RoadmapTaskTable extends _is.Table<int?> {
  RoadmapTaskTable({super.tableRelation}) : super(tableName: 'roadmap_task') {
    updateTable = RoadmapTaskUpdateTable(this);
    profileId = _is.ColumnInt(
      'profileId',
      this,
    );
    trackKey = _is.ColumnString(
      'trackKey',
      this,
    );
    categoryKey = _is.ColumnString(
      'categoryKey',
      this,
    );
    criterionKey = _is.ColumnString(
      'criterionKey',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    detail = _is.ColumnString(
      'detail',
      this,
    );
    dayIndex = _is.ColumnInt(
      'dayIndex',
      this,
    );
    estimatedMinutes = _is.ColumnInt(
      'estimatedMinutes',
      this,
    );
    kind = _is.ColumnString(
      'kind',
      this,
      hasDefault: true,
    );
    completed = _is.ColumnBool(
      'completed',
      this,
      hasDefault: true,
    );
    completedAt = _is.ColumnDateTime(
      'completedAt',
      this,
    );
  }

  late final RoadmapTaskUpdateTable updateTable;

  late final _is.ColumnInt profileId;

  late final _is.ColumnString trackKey;

  /// Key of the skill category this task builds, e.g. "dsa".
  late final _is.ColumnString categoryKey;

  /// Key of the rubric criterion this task satisfies when completed.
  late final _is.ColumnString criterionKey;

  late final _is.ColumnString title;

  late final _is.ColumnString detail;

  /// Day of the roadmap (0 = first day) the task is scheduled for.
  late final _is.ColumnInt dayIndex;

  late final _is.ColumnInt estimatedMinutes;

  /// "learn" for study tasks, "build" for tasks done on a real project.
  late final _is.ColumnString kind;

  late final _is.ColumnBool completed;

  late final _is.ColumnDateTime completedAt;

  @override
  List<_is.Column> get columns => [
    id,
    profileId,
    trackKey,
    categoryKey,
    criterionKey,
    title,
    detail,
    dayIndex,
    estimatedMinutes,
    kind,
    completed,
    completedAt,
  ];
}

class RoadmapTaskInclude extends _is.IncludeObject {
  RoadmapTaskInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RoadmapTask.t;
}

class RoadmapTaskIncludeList extends _is.IncludeList {
  RoadmapTaskIncludeList._({
    _is.WhereExpressionBuilder<RoadmapTaskTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RoadmapTask.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RoadmapTask.t;
}

class RoadmapTaskRepository {
  const RoadmapTaskRepository._();

  /// Returns a list of [RoadmapTask]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<RoadmapTask>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoadmapTaskTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoadmapTaskTable>? orderBy,
    _is.OrderByListBuilder<RoadmapTaskTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RoadmapTask>(
      where: where?.call(RoadmapTask.t),
      orderBy: orderBy?.call(RoadmapTask.t),
      orderByList: orderByList?.call(RoadmapTask.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [RoadmapTask] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<RoadmapTask?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoadmapTaskTable>? where,
    int? offset,
    _is.OrderByBuilder<RoadmapTaskTable>? orderBy,
    _is.OrderByListBuilder<RoadmapTaskTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RoadmapTask>(
      where: where?.call(RoadmapTask.t),
      orderBy: orderBy?.call(RoadmapTask.t),
      orderByList: orderByList?.call(RoadmapTask.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RoadmapTask] by its [id] or null if no such row exists.
  Future<RoadmapTask?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RoadmapTask>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RoadmapTask]s in the list and returns the inserted rows.
  ///
  /// The returned [RoadmapTask]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoadmapTask>> insert(
    _is.DatabaseSession session,
    List<RoadmapTask> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RoadmapTask>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RoadmapTask] and returns the inserted row.
  ///
  /// The returned [RoadmapTask] will have its `id` field set.
  Future<RoadmapTask> insertRow(
    _is.DatabaseSession session,
    RoadmapTask row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RoadmapTask>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RoadmapTask]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [RoadmapTask]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoadmapTask>> upsert(
    _is.DatabaseSession session,
    List<RoadmapTask> rows, {
    required _is.ColumnSelections<RoadmapTaskTable> conflictColumns,
    _is.ColumnSelections<RoadmapTaskTable>? updateColumns,
    _is.WhereExpressionBuilder<RoadmapTaskTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RoadmapTask>(
      rows,
      conflictColumns: conflictColumns(RoadmapTask.t),
      updateColumns: updateColumns?.call(RoadmapTask.t),
      updateWhere: updateWhere?.call(RoadmapTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RoadmapTask] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [RoadmapTask] will have its `id` field set.
  Future<RoadmapTask?> upsertRow(
    _is.DatabaseSession session,
    RoadmapTask row, {
    required _is.ColumnSelections<RoadmapTaskTable> conflictColumns,
    _is.ColumnSelections<RoadmapTaskTable>? updateColumns,
    _is.WhereExpressionBuilder<RoadmapTaskTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RoadmapTask>(
      row,
      conflictColumns: conflictColumns(RoadmapTask.t),
      updateColumns: updateColumns?.call(RoadmapTask.t),
      updateWhere: updateWhere?.call(RoadmapTask.t),
      transaction: transaction,
    );
  }

  /// Updates all [RoadmapTask]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoadmapTask>> update(
    _is.DatabaseSession session,
    List<RoadmapTask> rows, {
    _is.ColumnSelections<RoadmapTaskTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RoadmapTask>(
      rows,
      columns: columns?.call(RoadmapTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RoadmapTask]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RoadmapTask> updateRow(
    _is.DatabaseSession session,
    RoadmapTask row, {
    _is.ColumnSelections<RoadmapTaskTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RoadmapTask>(
      row,
      columns: columns?.call(RoadmapTask.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RoadmapTask] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RoadmapTask?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RoadmapTaskUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RoadmapTask>(
      id,
      columnValues: columnValues(RoadmapTask.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RoadmapTask]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoadmapTask>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RoadmapTaskUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RoadmapTaskTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoadmapTaskTable>? orderBy,
    _is.OrderByListBuilder<RoadmapTaskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RoadmapTask>(
      columnValues: columnValues(RoadmapTask.t.updateTable),
      where: where(RoadmapTask.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RoadmapTask.t),
      orderByList: orderByList?.call(RoadmapTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RoadmapTask]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoadmapTask>> delete(
    _is.DatabaseSession session,
    List<RoadmapTask> rows, {
    _is.OrderByBuilder<RoadmapTaskTable>? orderBy,
    _is.OrderByListBuilder<RoadmapTaskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RoadmapTask>(
      rows,
      orderBy: orderBy?.call(RoadmapTask.t),
      orderByList: orderByList?.call(RoadmapTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RoadmapTask].
  Future<RoadmapTask> deleteRow(
    _is.DatabaseSession session,
    RoadmapTask row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RoadmapTask>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoadmapTask>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RoadmapTaskTable> where,
    _is.OrderByBuilder<RoadmapTaskTable>? orderBy,
    _is.OrderByListBuilder<RoadmapTaskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RoadmapTask>(
      where: where(RoadmapTask.t),
      orderBy: orderBy?.call(RoadmapTask.t),
      orderByList: orderByList?.call(RoadmapTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoadmapTaskTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RoadmapTask>(
      where: where?.call(RoadmapTask.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RoadmapTask] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RoadmapTaskTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RoadmapTask>(
      where: where(RoadmapTask.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
