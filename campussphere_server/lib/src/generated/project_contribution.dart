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
import 'package:campussphere_server/src/generated/protocol.dart' as _i7teguqh;
import 'package:serverpod/serverpod.dart' as _is;

/// A student's role on a project. Created when an owner accepts an
/// application, so the membership itself is owner-confirmed. The student can
/// add a [summary] of what they built, which the owner then confirms.
abstract class ProjectContribution
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      skills: _i7teguqh.Protocol().deserialize<List<String>>(
        jsonSerialization['skills'],
      ),
      summary: jsonSerialization['summary'] as String?,
      summaryConfirmed: jsonSerialization['summaryConfirmed'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['summaryConfirmed'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = ProjectContributionTable();

  static const db = ProjectContributionRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ProjectContribution]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static ProjectContributionInclude include() {
    return ProjectContributionInclude._();
  }

  static ProjectContributionIncludeList includeList({
    _is.WhereExpressionBuilder<ProjectContributionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectContributionTable>? orderBy,
    _is.OrderByListBuilder<ProjectContributionTable>? orderByList,
    ProjectContributionInclude? include,
  }) {
    return ProjectContributionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProjectContribution.t),
      orderByList: orderByList?.call(ProjectContribution.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class ProjectContributionUpdateTable
    extends _is.UpdateTable<ProjectContributionTable> {
  ProjectContributionUpdateTable(super.table);

  _is.ColumnValue<int, int> projectId(int value) => _is.ColumnValue(
    table.projectId,
    value,
  );

  _is.ColumnValue<int, int> profileId(int value) => _is.ColumnValue(
    table.profileId,
    value,
  );

  _is.ColumnValue<String, String> role(String value) => _is.ColumnValue(
    table.role,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> skills(List<String> value) =>
      _is.ColumnValue(
        table.skills,
        value,
      );

  _is.ColumnValue<String, String> summary(String? value) => _is.ColumnValue(
    table.summary,
    value,
  );

  _is.ColumnValue<bool, bool> summaryConfirmed(bool value) => _is.ColumnValue(
    table.summaryConfirmed,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ProjectContributionTable extends _is.Table<int?> {
  ProjectContributionTable({super.tableRelation})
    : super(tableName: 'project_contribution') {
    updateTable = ProjectContributionUpdateTable(this);
    projectId = _is.ColumnInt(
      'projectId',
      this,
    );
    profileId = _is.ColumnInt(
      'profileId',
      this,
    );
    role = _is.ColumnString(
      'role',
      this,
    );
    skills = _is.ColumnSerializable<List<String>>(
      'skills',
      this,
    );
    summary = _is.ColumnString(
      'summary',
      this,
    );
    summaryConfirmed = _is.ColumnBool(
      'summaryConfirmed',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final ProjectContributionUpdateTable updateTable;

  late final _is.ColumnInt projectId;

  late final _is.ColumnInt profileId;

  late final _is.ColumnString role;

  /// Skills exercised in this role (copied from the vacancy).
  late final _is.ColumnSerializable<List<String>> skills;

  late final _is.ColumnString summary;

  /// True once the project owner has confirmed [summary].
  late final _is.ColumnBool summaryConfirmed;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    projectId,
    profileId,
    role,
    skills,
    summary,
    summaryConfirmed,
    createdAt,
  ];
}

class ProjectContributionInclude extends _is.IncludeObject {
  ProjectContributionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ProjectContribution.t;
}

class ProjectContributionIncludeList extends _is.IncludeList {
  ProjectContributionIncludeList._({
    _is.WhereExpressionBuilder<ProjectContributionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ProjectContribution.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ProjectContribution.t;
}

class ProjectContributionRepository {
  const ProjectContributionRepository._();

  /// Returns a list of [ProjectContribution]s matching the given query parameters.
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
  Future<List<ProjectContribution>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectContributionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectContributionTable>? orderBy,
    _is.OrderByListBuilder<ProjectContributionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ProjectContribution>(
      where: where?.call(ProjectContribution.t),
      orderBy: orderBy?.call(ProjectContribution.t),
      orderByList: orderByList?.call(ProjectContribution.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [ProjectContribution] matching the given query parameters.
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
  Future<ProjectContribution?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectContributionTable>? where,
    int? offset,
    _is.OrderByBuilder<ProjectContributionTable>? orderBy,
    _is.OrderByListBuilder<ProjectContributionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ProjectContribution>(
      where: where?.call(ProjectContribution.t),
      orderBy: orderBy?.call(ProjectContribution.t),
      orderByList: orderByList?.call(ProjectContribution.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ProjectContribution] by its [id] or null if no such row exists.
  Future<ProjectContribution?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ProjectContribution>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ProjectContribution]s in the list and returns the inserted rows.
  ///
  /// The returned [ProjectContribution]s will have their `id` fields set.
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
  Future<List<ProjectContribution>> insert(
    _is.DatabaseSession session,
    List<ProjectContribution> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ProjectContribution>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ProjectContribution] and returns the inserted row.
  ///
  /// The returned [ProjectContribution] will have its `id` field set.
  Future<ProjectContribution> insertRow(
    _is.DatabaseSession session,
    ProjectContribution row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ProjectContribution>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ProjectContribution]s in the list and returns the resulting rows.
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
  /// The returned [ProjectContribution]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectContribution>> upsert(
    _is.DatabaseSession session,
    List<ProjectContribution> rows, {
    required _is.ColumnSelections<ProjectContributionTable> conflictColumns,
    _is.ColumnSelections<ProjectContributionTable>? updateColumns,
    _is.WhereExpressionBuilder<ProjectContributionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ProjectContribution>(
      rows,
      conflictColumns: conflictColumns(ProjectContribution.t),
      updateColumns: updateColumns?.call(ProjectContribution.t),
      updateWhere: updateWhere?.call(ProjectContribution.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ProjectContribution] and returns the resulting row.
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
  /// The returned [ProjectContribution] will have its `id` field set.
  Future<ProjectContribution?> upsertRow(
    _is.DatabaseSession session,
    ProjectContribution row, {
    required _is.ColumnSelections<ProjectContributionTable> conflictColumns,
    _is.ColumnSelections<ProjectContributionTable>? updateColumns,
    _is.WhereExpressionBuilder<ProjectContributionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ProjectContribution>(
      row,
      conflictColumns: conflictColumns(ProjectContribution.t),
      updateColumns: updateColumns?.call(ProjectContribution.t),
      updateWhere: updateWhere?.call(ProjectContribution.t),
      transaction: transaction,
    );
  }

  /// Updates all [ProjectContribution]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectContribution>> update(
    _is.DatabaseSession session,
    List<ProjectContribution> rows, {
    _is.ColumnSelections<ProjectContributionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ProjectContribution>(
      rows,
      columns: columns?.call(ProjectContribution.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ProjectContribution]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ProjectContribution> updateRow(
    _is.DatabaseSession session,
    ProjectContribution row, {
    _is.ColumnSelections<ProjectContributionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ProjectContribution>(
      row,
      columns: columns?.call(ProjectContribution.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ProjectContribution] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ProjectContribution?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ProjectContributionUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ProjectContribution>(
      id,
      columnValues: columnValues(ProjectContribution.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ProjectContribution]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectContribution>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ProjectContributionUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ProjectContributionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectContributionTable>? orderBy,
    _is.OrderByListBuilder<ProjectContributionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ProjectContribution>(
      columnValues: columnValues(ProjectContribution.t.updateTable),
      where: where(ProjectContribution.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProjectContribution.t),
      orderByList: orderByList?.call(ProjectContribution.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ProjectContribution]s in the list and returns the deleted rows.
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
  Future<List<ProjectContribution>> delete(
    _is.DatabaseSession session,
    List<ProjectContribution> rows, {
    _is.OrderByBuilder<ProjectContributionTable>? orderBy,
    _is.OrderByListBuilder<ProjectContributionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ProjectContribution>(
      rows,
      orderBy: orderBy?.call(ProjectContribution.t),
      orderByList: orderByList?.call(ProjectContribution.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ProjectContribution].
  Future<ProjectContribution> deleteRow(
    _is.DatabaseSession session,
    ProjectContribution row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ProjectContribution>(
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
  Future<List<ProjectContribution>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProjectContributionTable> where,
    _is.OrderByBuilder<ProjectContributionTable>? orderBy,
    _is.OrderByListBuilder<ProjectContributionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ProjectContribution>(
      where: where(ProjectContribution.t),
      orderBy: orderBy?.call(ProjectContribution.t),
      orderByList: orderByList?.call(ProjectContribution.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectContributionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ProjectContribution>(
      where: where?.call(ProjectContribution.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ProjectContribution] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProjectContributionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ProjectContribution>(
      where: where(ProjectContribution.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
