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

abstract class ProjectComment
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = ProjectCommentTable();

  static const db = ProjectCommentRepository._();

  @override
  int? id;

  int projectId;

  int profileId;

  String authorName;

  String text;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ProjectComment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static ProjectCommentInclude include() {
    return ProjectCommentInclude._();
  }

  static ProjectCommentIncludeList includeList({
    _is.WhereExpressionBuilder<ProjectCommentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectCommentTable>? orderBy,
    _is.OrderByListBuilder<ProjectCommentTable>? orderByList,
    ProjectCommentInclude? include,
  }) {
    return ProjectCommentIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProjectComment.t),
      orderByList: orderByList?.call(ProjectComment.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class ProjectCommentUpdateTable extends _is.UpdateTable<ProjectCommentTable> {
  ProjectCommentUpdateTable(super.table);

  _is.ColumnValue<int, int> projectId(int value) => _is.ColumnValue(
    table.projectId,
    value,
  );

  _is.ColumnValue<int, int> profileId(int value) => _is.ColumnValue(
    table.profileId,
    value,
  );

  _is.ColumnValue<String, String> authorName(String value) => _is.ColumnValue(
    table.authorName,
    value,
  );

  _is.ColumnValue<String, String> text(String value) => _is.ColumnValue(
    table.text,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ProjectCommentTable extends _is.Table<int?> {
  ProjectCommentTable({super.tableRelation})
    : super(tableName: 'project_comment') {
    updateTable = ProjectCommentUpdateTable(this);
    projectId = _is.ColumnInt(
      'projectId',
      this,
    );
    profileId = _is.ColumnInt(
      'profileId',
      this,
    );
    authorName = _is.ColumnString(
      'authorName',
      this,
    );
    text = _is.ColumnString(
      'text',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final ProjectCommentUpdateTable updateTable;

  late final _is.ColumnInt projectId;

  late final _is.ColumnInt profileId;

  late final _is.ColumnString authorName;

  late final _is.ColumnString text;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    projectId,
    profileId,
    authorName,
    text,
    createdAt,
  ];
}

class ProjectCommentInclude extends _is.IncludeObject {
  ProjectCommentInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ProjectComment.t;
}

class ProjectCommentIncludeList extends _is.IncludeList {
  ProjectCommentIncludeList._({
    _is.WhereExpressionBuilder<ProjectCommentTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ProjectComment.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ProjectComment.t;
}

class ProjectCommentRepository {
  const ProjectCommentRepository._();

  /// Returns a list of [ProjectComment]s matching the given query parameters.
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
  Future<List<ProjectComment>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectCommentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectCommentTable>? orderBy,
    _is.OrderByListBuilder<ProjectCommentTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ProjectComment>(
      where: where?.call(ProjectComment.t),
      orderBy: orderBy?.call(ProjectComment.t),
      orderByList: orderByList?.call(ProjectComment.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [ProjectComment] matching the given query parameters.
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
  Future<ProjectComment?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectCommentTable>? where,
    int? offset,
    _is.OrderByBuilder<ProjectCommentTable>? orderBy,
    _is.OrderByListBuilder<ProjectCommentTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ProjectComment>(
      where: where?.call(ProjectComment.t),
      orderBy: orderBy?.call(ProjectComment.t),
      orderByList: orderByList?.call(ProjectComment.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ProjectComment] by its [id] or null if no such row exists.
  Future<ProjectComment?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ProjectComment>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ProjectComment]s in the list and returns the inserted rows.
  ///
  /// The returned [ProjectComment]s will have their `id` fields set.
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
  Future<List<ProjectComment>> insert(
    _is.DatabaseSession session,
    List<ProjectComment> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ProjectComment>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ProjectComment] and returns the inserted row.
  ///
  /// The returned [ProjectComment] will have its `id` field set.
  Future<ProjectComment> insertRow(
    _is.DatabaseSession session,
    ProjectComment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ProjectComment>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ProjectComment]s in the list and returns the resulting rows.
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
  /// The returned [ProjectComment]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectComment>> upsert(
    _is.DatabaseSession session,
    List<ProjectComment> rows, {
    required _is.ColumnSelections<ProjectCommentTable> conflictColumns,
    _is.ColumnSelections<ProjectCommentTable>? updateColumns,
    _is.WhereExpressionBuilder<ProjectCommentTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ProjectComment>(
      rows,
      conflictColumns: conflictColumns(ProjectComment.t),
      updateColumns: updateColumns?.call(ProjectComment.t),
      updateWhere: updateWhere?.call(ProjectComment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ProjectComment] and returns the resulting row.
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
  /// The returned [ProjectComment] will have its `id` field set.
  Future<ProjectComment?> upsertRow(
    _is.DatabaseSession session,
    ProjectComment row, {
    required _is.ColumnSelections<ProjectCommentTable> conflictColumns,
    _is.ColumnSelections<ProjectCommentTable>? updateColumns,
    _is.WhereExpressionBuilder<ProjectCommentTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ProjectComment>(
      row,
      conflictColumns: conflictColumns(ProjectComment.t),
      updateColumns: updateColumns?.call(ProjectComment.t),
      updateWhere: updateWhere?.call(ProjectComment.t),
      transaction: transaction,
    );
  }

  /// Updates all [ProjectComment]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectComment>> update(
    _is.DatabaseSession session,
    List<ProjectComment> rows, {
    _is.ColumnSelections<ProjectCommentTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ProjectComment>(
      rows,
      columns: columns?.call(ProjectComment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ProjectComment]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ProjectComment> updateRow(
    _is.DatabaseSession session,
    ProjectComment row, {
    _is.ColumnSelections<ProjectCommentTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ProjectComment>(
      row,
      columns: columns?.call(ProjectComment.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ProjectComment] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ProjectComment?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ProjectCommentUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ProjectComment>(
      id,
      columnValues: columnValues(ProjectComment.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ProjectComment]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectComment>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ProjectCommentUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ProjectCommentTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectCommentTable>? orderBy,
    _is.OrderByListBuilder<ProjectCommentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ProjectComment>(
      columnValues: columnValues(ProjectComment.t.updateTable),
      where: where(ProjectComment.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProjectComment.t),
      orderByList: orderByList?.call(ProjectComment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ProjectComment]s in the list and returns the deleted rows.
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
  Future<List<ProjectComment>> delete(
    _is.DatabaseSession session,
    List<ProjectComment> rows, {
    _is.OrderByBuilder<ProjectCommentTable>? orderBy,
    _is.OrderByListBuilder<ProjectCommentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ProjectComment>(
      rows,
      orderBy: orderBy?.call(ProjectComment.t),
      orderByList: orderByList?.call(ProjectComment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ProjectComment].
  Future<ProjectComment> deleteRow(
    _is.DatabaseSession session,
    ProjectComment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ProjectComment>(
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
  Future<List<ProjectComment>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProjectCommentTable> where,
    _is.OrderByBuilder<ProjectCommentTable>? orderBy,
    _is.OrderByListBuilder<ProjectCommentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ProjectComment>(
      where: where(ProjectComment.t),
      orderBy: orderBy?.call(ProjectComment.t),
      orderByList: orderByList?.call(ProjectComment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectCommentTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ProjectComment>(
      where: where?.call(ProjectComment.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ProjectComment] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProjectCommentTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ProjectComment>(
      where: where(ProjectComment.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
