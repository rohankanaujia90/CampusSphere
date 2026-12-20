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

abstract class ProjectBookmark
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ProjectBookmark._({
    this.id,
    required this.projectId,
    required this.profileId,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory ProjectBookmark({
    int? id,
    required int projectId,
    required int profileId,
    DateTime? createdAt,
  }) = _ProjectBookmarkImpl;

  factory ProjectBookmark.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProjectBookmark(
      id: jsonSerialization['id'] as int?,
      projectId: jsonSerialization['projectId'] as int,
      profileId: jsonSerialization['profileId'] as int,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = ProjectBookmarkTable();

  static const db = ProjectBookmarkRepository._();

  @override
  int? id;

  int projectId;

  int profileId;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ProjectBookmark]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ProjectBookmark copyWith({
    int? id,
    int? projectId,
    int? profileId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProjectBookmark',
      if (id != null) 'id': id,
      'projectId': projectId,
      'profileId': profileId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProjectBookmark',
      if (id != null) 'id': id,
      'projectId': projectId,
      'profileId': profileId,
      'createdAt': createdAt.toJson(),
    };
  }

  static ProjectBookmarkInclude include() {
    return ProjectBookmarkInclude._();
  }

  static ProjectBookmarkIncludeList includeList({
    _is.WhereExpressionBuilder<ProjectBookmarkTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectBookmarkTable>? orderBy,
    _is.OrderByListBuilder<ProjectBookmarkTable>? orderByList,
    ProjectBookmarkInclude? include,
  }) {
    return ProjectBookmarkIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProjectBookmark.t),
      orderByList: orderByList?.call(ProjectBookmark.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProjectBookmarkImpl extends ProjectBookmark {
  _ProjectBookmarkImpl({
    int? id,
    required int projectId,
    required int profileId,
    DateTime? createdAt,
  }) : super._(
         id: id,
         projectId: projectId,
         profileId: profileId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ProjectBookmark]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ProjectBookmark copyWith({
    Object? id = _Undefined,
    int? projectId,
    int? profileId,
    DateTime? createdAt,
  }) {
    return ProjectBookmark(
      id: id is int? ? id : this.id,
      projectId: projectId ?? this.projectId,
      profileId: profileId ?? this.profileId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ProjectBookmarkUpdateTable extends _is.UpdateTable<ProjectBookmarkTable> {
  ProjectBookmarkUpdateTable(super.table);

  _is.ColumnValue<int, int> projectId(int value) => _is.ColumnValue(
    table.projectId,
    value,
  );

  _is.ColumnValue<int, int> profileId(int value) => _is.ColumnValue(
    table.profileId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ProjectBookmarkTable extends _is.Table<int?> {
  ProjectBookmarkTable({super.tableRelation})
    : super(tableName: 'project_bookmark') {
    updateTable = ProjectBookmarkUpdateTable(this);
    projectId = _is.ColumnInt(
      'projectId',
      this,
    );
    profileId = _is.ColumnInt(
      'profileId',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final ProjectBookmarkUpdateTable updateTable;

  late final _is.ColumnInt projectId;

  late final _is.ColumnInt profileId;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    projectId,
    profileId,
    createdAt,
  ];
}

class ProjectBookmarkInclude extends _is.IncludeObject {
  ProjectBookmarkInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ProjectBookmark.t;
}

class ProjectBookmarkIncludeList extends _is.IncludeList {
  ProjectBookmarkIncludeList._({
    _is.WhereExpressionBuilder<ProjectBookmarkTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ProjectBookmark.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ProjectBookmark.t;
}

class ProjectBookmarkRepository {
  const ProjectBookmarkRepository._();

  /// Returns a list of [ProjectBookmark]s matching the given query parameters.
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
  Future<List<ProjectBookmark>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectBookmarkTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectBookmarkTable>? orderBy,
    _is.OrderByListBuilder<ProjectBookmarkTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ProjectBookmark>(
      where: where?.call(ProjectBookmark.t),
      orderBy: orderBy?.call(ProjectBookmark.t),
      orderByList: orderByList?.call(ProjectBookmark.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [ProjectBookmark] matching the given query parameters.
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
  Future<ProjectBookmark?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectBookmarkTable>? where,
    int? offset,
    _is.OrderByBuilder<ProjectBookmarkTable>? orderBy,
    _is.OrderByListBuilder<ProjectBookmarkTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ProjectBookmark>(
      where: where?.call(ProjectBookmark.t),
      orderBy: orderBy?.call(ProjectBookmark.t),
      orderByList: orderByList?.call(ProjectBookmark.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ProjectBookmark] by its [id] or null if no such row exists.
  Future<ProjectBookmark?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ProjectBookmark>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ProjectBookmark]s in the list and returns the inserted rows.
  ///
  /// The returned [ProjectBookmark]s will have their `id` fields set.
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
  Future<List<ProjectBookmark>> insert(
    _is.DatabaseSession session,
    List<ProjectBookmark> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ProjectBookmark>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ProjectBookmark] and returns the inserted row.
  ///
  /// The returned [ProjectBookmark] will have its `id` field set.
  Future<ProjectBookmark> insertRow(
    _is.DatabaseSession session,
    ProjectBookmark row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ProjectBookmark>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ProjectBookmark]s in the list and returns the resulting rows.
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
  /// The returned [ProjectBookmark]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectBookmark>> upsert(
    _is.DatabaseSession session,
    List<ProjectBookmark> rows, {
    required _is.ColumnSelections<ProjectBookmarkTable> conflictColumns,
    _is.ColumnSelections<ProjectBookmarkTable>? updateColumns,
    _is.WhereExpressionBuilder<ProjectBookmarkTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ProjectBookmark>(
      rows,
      conflictColumns: conflictColumns(ProjectBookmark.t),
      updateColumns: updateColumns?.call(ProjectBookmark.t),
      updateWhere: updateWhere?.call(ProjectBookmark.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ProjectBookmark] and returns the resulting row.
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
  /// The returned [ProjectBookmark] will have its `id` field set.
  Future<ProjectBookmark?> upsertRow(
    _is.DatabaseSession session,
    ProjectBookmark row, {
    required _is.ColumnSelections<ProjectBookmarkTable> conflictColumns,
    _is.ColumnSelections<ProjectBookmarkTable>? updateColumns,
    _is.WhereExpressionBuilder<ProjectBookmarkTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ProjectBookmark>(
      row,
      conflictColumns: conflictColumns(ProjectBookmark.t),
      updateColumns: updateColumns?.call(ProjectBookmark.t),
      updateWhere: updateWhere?.call(ProjectBookmark.t),
      transaction: transaction,
    );
  }

  /// Updates all [ProjectBookmark]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectBookmark>> update(
    _is.DatabaseSession session,
    List<ProjectBookmark> rows, {
    _is.ColumnSelections<ProjectBookmarkTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ProjectBookmark>(
      rows,
      columns: columns?.call(ProjectBookmark.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ProjectBookmark]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ProjectBookmark> updateRow(
    _is.DatabaseSession session,
    ProjectBookmark row, {
    _is.ColumnSelections<ProjectBookmarkTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ProjectBookmark>(
      row,
      columns: columns?.call(ProjectBookmark.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ProjectBookmark] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ProjectBookmark?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ProjectBookmarkUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ProjectBookmark>(
      id,
      columnValues: columnValues(ProjectBookmark.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ProjectBookmark]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectBookmark>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ProjectBookmarkUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ProjectBookmarkTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectBookmarkTable>? orderBy,
    _is.OrderByListBuilder<ProjectBookmarkTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ProjectBookmark>(
      columnValues: columnValues(ProjectBookmark.t.updateTable),
      where: where(ProjectBookmark.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProjectBookmark.t),
      orderByList: orderByList?.call(ProjectBookmark.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ProjectBookmark]s in the list and returns the deleted rows.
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
  Future<List<ProjectBookmark>> delete(
    _is.DatabaseSession session,
    List<ProjectBookmark> rows, {
    _is.OrderByBuilder<ProjectBookmarkTable>? orderBy,
    _is.OrderByListBuilder<ProjectBookmarkTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ProjectBookmark>(
      rows,
      orderBy: orderBy?.call(ProjectBookmark.t),
      orderByList: orderByList?.call(ProjectBookmark.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ProjectBookmark].
  Future<ProjectBookmark> deleteRow(
    _is.DatabaseSession session,
    ProjectBookmark row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ProjectBookmark>(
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
  Future<List<ProjectBookmark>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProjectBookmarkTable> where,
    _is.OrderByBuilder<ProjectBookmarkTable>? orderBy,
    _is.OrderByListBuilder<ProjectBookmarkTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ProjectBookmark>(
      where: where(ProjectBookmark.t),
      orderBy: orderBy?.call(ProjectBookmark.t),
      orderByList: orderByList?.call(ProjectBookmark.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectBookmarkTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ProjectBookmark>(
      where: where?.call(ProjectBookmark.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ProjectBookmark] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProjectBookmarkTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ProjectBookmark>(
      where: where(ProjectBookmark.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
