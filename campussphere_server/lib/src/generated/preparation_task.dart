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

/// One step of a Deadline Intelligence preparation plan.
abstract class PreparationTask
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      dueDate: _is.DateTimeJsonExtension.fromJson(jsonSerialization['dueDate']),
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

  static final t = PreparationTaskTable();

  static const db = PreparationTaskRepository._();

  @override
  int? id;

  int savedOpportunityId;

  /// planning, registration, prototype, testing, docs, demo or submit.
  String kind;

  String title;

  int sortOrder;

  DateTime dueDate;

  bool completed;

  DateTime? completedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [PreparationTask]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static PreparationTaskInclude include() {
    return PreparationTaskInclude._();
  }

  static PreparationTaskIncludeList includeList({
    _is.WhereExpressionBuilder<PreparationTaskTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PreparationTaskTable>? orderBy,
    _is.OrderByListBuilder<PreparationTaskTable>? orderByList,
    PreparationTaskInclude? include,
  }) {
    return PreparationTaskIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PreparationTask.t),
      orderByList: orderByList?.call(PreparationTask.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class PreparationTaskUpdateTable extends _is.UpdateTable<PreparationTaskTable> {
  PreparationTaskUpdateTable(super.table);

  _is.ColumnValue<int, int> savedOpportunityId(int value) => _is.ColumnValue(
    table.savedOpportunityId,
    value,
  );

  _is.ColumnValue<String, String> kind(String value) => _is.ColumnValue(
    table.kind,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<int, int> sortOrder(int value) => _is.ColumnValue(
    table.sortOrder,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> dueDate(DateTime value) =>
      _is.ColumnValue(
        table.dueDate,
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

class PreparationTaskTable extends _is.Table<int?> {
  PreparationTaskTable({super.tableRelation})
    : super(tableName: 'preparation_task') {
    updateTable = PreparationTaskUpdateTable(this);
    savedOpportunityId = _is.ColumnInt(
      'savedOpportunityId',
      this,
    );
    kind = _is.ColumnString(
      'kind',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    sortOrder = _is.ColumnInt(
      'sortOrder',
      this,
    );
    dueDate = _is.ColumnDateTime(
      'dueDate',
      this,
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

  late final PreparationTaskUpdateTable updateTable;

  late final _is.ColumnInt savedOpportunityId;

  /// planning, registration, prototype, testing, docs, demo or submit.
  late final _is.ColumnString kind;

  late final _is.ColumnString title;

  late final _is.ColumnInt sortOrder;

  late final _is.ColumnDateTime dueDate;

  late final _is.ColumnBool completed;

  late final _is.ColumnDateTime completedAt;

  @override
  List<_is.Column> get columns => [
    id,
    savedOpportunityId,
    kind,
    title,
    sortOrder,
    dueDate,
    completed,
    completedAt,
  ];
}

class PreparationTaskInclude extends _is.IncludeObject {
  PreparationTaskInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => PreparationTask.t;
}

class PreparationTaskIncludeList extends _is.IncludeList {
  PreparationTaskIncludeList._({
    _is.WhereExpressionBuilder<PreparationTaskTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PreparationTask.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => PreparationTask.t;
}

class PreparationTaskRepository {
  const PreparationTaskRepository._();

  /// Returns a list of [PreparationTask]s matching the given query parameters.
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
  Future<List<PreparationTask>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PreparationTaskTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PreparationTaskTable>? orderBy,
    _is.OrderByListBuilder<PreparationTaskTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PreparationTask>(
      where: where?.call(PreparationTask.t),
      orderBy: orderBy?.call(PreparationTask.t),
      orderByList: orderByList?.call(PreparationTask.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [PreparationTask] matching the given query parameters.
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
  Future<PreparationTask?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PreparationTaskTable>? where,
    int? offset,
    _is.OrderByBuilder<PreparationTaskTable>? orderBy,
    _is.OrderByListBuilder<PreparationTaskTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PreparationTask>(
      where: where?.call(PreparationTask.t),
      orderBy: orderBy?.call(PreparationTask.t),
      orderByList: orderByList?.call(PreparationTask.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PreparationTask] by its [id] or null if no such row exists.
  Future<PreparationTask?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PreparationTask>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PreparationTask]s in the list and returns the inserted rows.
  ///
  /// The returned [PreparationTask]s will have their `id` fields set.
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
  Future<List<PreparationTask>> insert(
    _is.DatabaseSession session,
    List<PreparationTask> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<PreparationTask>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [PreparationTask] and returns the inserted row.
  ///
  /// The returned [PreparationTask] will have its `id` field set.
  Future<PreparationTask> insertRow(
    _is.DatabaseSession session,
    PreparationTask row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<PreparationTask>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [PreparationTask]s in the list and returns the resulting rows.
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
  /// The returned [PreparationTask]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PreparationTask>> upsert(
    _is.DatabaseSession session,
    List<PreparationTask> rows, {
    required _is.ColumnSelections<PreparationTaskTable> conflictColumns,
    _is.ColumnSelections<PreparationTaskTable>? updateColumns,
    _is.WhereExpressionBuilder<PreparationTaskTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<PreparationTask>(
      rows,
      conflictColumns: conflictColumns(PreparationTask.t),
      updateColumns: updateColumns?.call(PreparationTask.t),
      updateWhere: updateWhere?.call(PreparationTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [PreparationTask] and returns the resulting row.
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
  /// The returned [PreparationTask] will have its `id` field set.
  Future<PreparationTask?> upsertRow(
    _is.DatabaseSession session,
    PreparationTask row, {
    required _is.ColumnSelections<PreparationTaskTable> conflictColumns,
    _is.ColumnSelections<PreparationTaskTable>? updateColumns,
    _is.WhereExpressionBuilder<PreparationTaskTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<PreparationTask>(
      row,
      conflictColumns: conflictColumns(PreparationTask.t),
      updateColumns: updateColumns?.call(PreparationTask.t),
      updateWhere: updateWhere?.call(PreparationTask.t),
      transaction: transaction,
    );
  }

  /// Updates all [PreparationTask]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PreparationTask>> update(
    _is.DatabaseSession session,
    List<PreparationTask> rows, {
    _is.ColumnSelections<PreparationTaskTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<PreparationTask>(
      rows,
      columns: columns?.call(PreparationTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [PreparationTask]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PreparationTask> updateRow(
    _is.DatabaseSession session,
    PreparationTask row, {
    _is.ColumnSelections<PreparationTaskTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<PreparationTask>(
      row,
      columns: columns?.call(PreparationTask.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PreparationTask] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PreparationTask?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PreparationTaskUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<PreparationTask>(
      id,
      columnValues: columnValues(PreparationTask.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PreparationTask]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PreparationTask>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PreparationTaskUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<PreparationTaskTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PreparationTaskTable>? orderBy,
    _is.OrderByListBuilder<PreparationTaskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<PreparationTask>(
      columnValues: columnValues(PreparationTask.t.updateTable),
      where: where(PreparationTask.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PreparationTask.t),
      orderByList: orderByList?.call(PreparationTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [PreparationTask]s in the list and returns the deleted rows.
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
  Future<List<PreparationTask>> delete(
    _is.DatabaseSession session,
    List<PreparationTask> rows, {
    _is.OrderByBuilder<PreparationTaskTable>? orderBy,
    _is.OrderByListBuilder<PreparationTaskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<PreparationTask>(
      rows,
      orderBy: orderBy?.call(PreparationTask.t),
      orderByList: orderByList?.call(PreparationTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [PreparationTask].
  Future<PreparationTask> deleteRow(
    _is.DatabaseSession session,
    PreparationTask row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PreparationTask>(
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
  Future<List<PreparationTask>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PreparationTaskTable> where,
    _is.OrderByBuilder<PreparationTaskTable>? orderBy,
    _is.OrderByListBuilder<PreparationTaskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<PreparationTask>(
      where: where(PreparationTask.t),
      orderBy: orderBy?.call(PreparationTask.t),
      orderByList: orderByList?.call(PreparationTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PreparationTaskTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<PreparationTask>(
      where: where?.call(PreparationTask.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PreparationTask] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PreparationTaskTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PreparationTask>(
      where: where(PreparationTask.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
