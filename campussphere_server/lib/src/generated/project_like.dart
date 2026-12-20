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

abstract class ProjectLike
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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

  static final t = ProjectLikeTable();

  static const db = ProjectLikeRepository._();

  @override
  int? id;

  int projectId;

  int profileId;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ProjectLike]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static ProjectLikeInclude include() {
    return ProjectLikeInclude._();
  }

  static ProjectLikeIncludeList includeList({
    _is.WhereExpressionBuilder<ProjectLikeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectLikeTable>? orderBy,
    _is.OrderByListBuilder<ProjectLikeTable>? orderByList,
    ProjectLikeInclude? include,
  }) {
    return ProjectLikeIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProjectLike.t),
      orderByList: orderByList?.call(ProjectLike.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class ProjectLikeUpdateTable extends _is.UpdateTable<ProjectLikeTable> {
  ProjectLikeUpdateTable(super.table);

  _is.ColumnValue<int, int> projectId(int value) => _is.ColumnValue(
    table.projectId,
    value,
  );

  _is.ColumnValue<int, int> profileId(int value) => _is.ColumnValue(
    table.profileId,
    value,
  );
}

class ProjectLikeTable extends _is.Table<int?> {
  ProjectLikeTable({super.tableRelation}) : super(tableName: 'project_like') {
    updateTable = ProjectLikeUpdateTable(this);
    projectId = _is.ColumnInt(
      'projectId',
      this,
    );
    profileId = _is.ColumnInt(
      'profileId',
      this,
    );
  }

  late final ProjectLikeUpdateTable updateTable;

  late final _is.ColumnInt projectId;

  late final _is.ColumnInt profileId;

  @override
  List<_is.Column> get columns => [
    id,
    projectId,
    profileId,
  ];
}

class ProjectLikeInclude extends _is.IncludeObject {
  ProjectLikeInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ProjectLike.t;
}

class ProjectLikeIncludeList extends _is.IncludeList {
  ProjectLikeIncludeList._({
    _is.WhereExpressionBuilder<ProjectLikeTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ProjectLike.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ProjectLike.t;
}

class ProjectLikeRepository {
  const ProjectLikeRepository._();

  /// Returns a list of [ProjectLike]s matching the given query parameters.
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
  Future<List<ProjectLike>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectLikeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectLikeTable>? orderBy,
    _is.OrderByListBuilder<ProjectLikeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ProjectLike>(
      where: where?.call(ProjectLike.t),
      orderBy: orderBy?.call(ProjectLike.t),
      orderByList: orderByList?.call(ProjectLike.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [ProjectLike] matching the given query parameters.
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
  Future<ProjectLike?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectLikeTable>? where,
    int? offset,
    _is.OrderByBuilder<ProjectLikeTable>? orderBy,
    _is.OrderByListBuilder<ProjectLikeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ProjectLike>(
      where: where?.call(ProjectLike.t),
      orderBy: orderBy?.call(ProjectLike.t),
      orderByList: orderByList?.call(ProjectLike.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ProjectLike] by its [id] or null if no such row exists.
  Future<ProjectLike?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ProjectLike>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ProjectLike]s in the list and returns the inserted rows.
  ///
  /// The returned [ProjectLike]s will have their `id` fields set.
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
  Future<List<ProjectLike>> insert(
    _is.DatabaseSession session,
    List<ProjectLike> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ProjectLike>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ProjectLike] and returns the inserted row.
  ///
  /// The returned [ProjectLike] will have its `id` field set.
  Future<ProjectLike> insertRow(
    _is.DatabaseSession session,
    ProjectLike row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ProjectLike>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ProjectLike]s in the list and returns the resulting rows.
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
  /// The returned [ProjectLike]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectLike>> upsert(
    _is.DatabaseSession session,
    List<ProjectLike> rows, {
    required _is.ColumnSelections<ProjectLikeTable> conflictColumns,
    _is.ColumnSelections<ProjectLikeTable>? updateColumns,
    _is.WhereExpressionBuilder<ProjectLikeTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ProjectLike>(
      rows,
      conflictColumns: conflictColumns(ProjectLike.t),
      updateColumns: updateColumns?.call(ProjectLike.t),
      updateWhere: updateWhere?.call(ProjectLike.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ProjectLike] and returns the resulting row.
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
  /// The returned [ProjectLike] will have its `id` field set.
  Future<ProjectLike?> upsertRow(
    _is.DatabaseSession session,
    ProjectLike row, {
    required _is.ColumnSelections<ProjectLikeTable> conflictColumns,
    _is.ColumnSelections<ProjectLikeTable>? updateColumns,
    _is.WhereExpressionBuilder<ProjectLikeTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ProjectLike>(
      row,
      conflictColumns: conflictColumns(ProjectLike.t),
      updateColumns: updateColumns?.call(ProjectLike.t),
      updateWhere: updateWhere?.call(ProjectLike.t),
      transaction: transaction,
    );
  }

  /// Updates all [ProjectLike]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectLike>> update(
    _is.DatabaseSession session,
    List<ProjectLike> rows, {
    _is.ColumnSelections<ProjectLikeTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ProjectLike>(
      rows,
      columns: columns?.call(ProjectLike.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ProjectLike]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ProjectLike> updateRow(
    _is.DatabaseSession session,
    ProjectLike row, {
    _is.ColumnSelections<ProjectLikeTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ProjectLike>(
      row,
      columns: columns?.call(ProjectLike.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ProjectLike] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ProjectLike?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ProjectLikeUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ProjectLike>(
      id,
      columnValues: columnValues(ProjectLike.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ProjectLike]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectLike>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ProjectLikeUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ProjectLikeTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectLikeTable>? orderBy,
    _is.OrderByListBuilder<ProjectLikeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ProjectLike>(
      columnValues: columnValues(ProjectLike.t.updateTable),
      where: where(ProjectLike.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProjectLike.t),
      orderByList: orderByList?.call(ProjectLike.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ProjectLike]s in the list and returns the deleted rows.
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
  Future<List<ProjectLike>> delete(
    _is.DatabaseSession session,
    List<ProjectLike> rows, {
    _is.OrderByBuilder<ProjectLikeTable>? orderBy,
    _is.OrderByListBuilder<ProjectLikeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ProjectLike>(
      rows,
      orderBy: orderBy?.call(ProjectLike.t),
      orderByList: orderByList?.call(ProjectLike.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ProjectLike].
  Future<ProjectLike> deleteRow(
    _is.DatabaseSession session,
    ProjectLike row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ProjectLike>(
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
  Future<List<ProjectLike>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProjectLikeTable> where,
    _is.OrderByBuilder<ProjectLikeTable>? orderBy,
    _is.OrderByListBuilder<ProjectLikeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ProjectLike>(
      where: where(ProjectLike.t),
      orderBy: orderBy?.call(ProjectLike.t),
      orderByList: orderByList?.call(ProjectLike.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectLikeTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ProjectLike>(
      where: where?.call(ProjectLike.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ProjectLike] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProjectLikeTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ProjectLike>(
      where: where(ProjectLike.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
