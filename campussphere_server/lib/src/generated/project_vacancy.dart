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
import 'vacancy_status.dart' as _ixmsapj4;

/// An open role on a project (TeamUp).
abstract class ProjectVacancy
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ProjectVacancy._({
    this.id,
    required this.projectId,
    required this.role,
    required this.responsibilities,
    required this.requiredSkills,
    required this.niceToHaveSkills,
    int? hoursPerWeek,
    int? durationWeeks,
    bool? openToLearners,
    _ixmsapj4.VacancyStatus? status,
    DateTime? createdAt,
  }) : hoursPerWeek = hoursPerWeek ?? 5,
       durationWeeks = durationWeeks ?? 8,
       openToLearners = openToLearners ?? true,
       status = status ?? _ixmsapj4.VacancyStatus.open,
       createdAt = createdAt ?? DateTime.now();

  factory ProjectVacancy({
    int? id,
    required int projectId,
    required String role,
    required String responsibilities,
    required List<String> requiredSkills,
    required List<String> niceToHaveSkills,
    int? hoursPerWeek,
    int? durationWeeks,
    bool? openToLearners,
    _ixmsapj4.VacancyStatus? status,
    DateTime? createdAt,
  }) = _ProjectVacancyImpl;

  factory ProjectVacancy.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProjectVacancy(
      id: jsonSerialization['id'] as int?,
      projectId: jsonSerialization['projectId'] as int,
      role: jsonSerialization['role'] as String,
      responsibilities: jsonSerialization['responsibilities'] as String,
      requiredSkills: _i7teguqh.Protocol().deserialize<List<String>>(
        jsonSerialization['requiredSkills'],
      ),
      niceToHaveSkills: _i7teguqh.Protocol().deserialize<List<String>>(
        jsonSerialization['niceToHaveSkills'],
      ),
      hoursPerWeek: jsonSerialization['hoursPerWeek'] as int?,
      durationWeeks: jsonSerialization['durationWeeks'] as int?,
      openToLearners: jsonSerialization['openToLearners'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['openToLearners']),
      status: jsonSerialization['status'] == null
          ? null
          : _ixmsapj4.VacancyStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = ProjectVacancyTable();

  static const db = ProjectVacancyRepository._();

  @override
  int? id;

  int projectId;

  /// e.g. "Flutter developer", "UI/UX designer".
  String role;

  String responsibilities;

  List<String> requiredSkills;

  List<String> niceToHaveSkills;

  int hoursPerWeek;

  int durationWeeks;

  /// Whether students still learning the required skills are welcome.
  bool openToLearners;

  _ixmsapj4.VacancyStatus status;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ProjectVacancy]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ProjectVacancy copyWith({
    int? id,
    int? projectId,
    String? role,
    String? responsibilities,
    List<String>? requiredSkills,
    List<String>? niceToHaveSkills,
    int? hoursPerWeek,
    int? durationWeeks,
    bool? openToLearners,
    _ixmsapj4.VacancyStatus? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProjectVacancy',
      if (id != null) 'id': id,
      'projectId': projectId,
      'role': role,
      'responsibilities': responsibilities,
      'requiredSkills': requiredSkills.toJson(),
      'niceToHaveSkills': niceToHaveSkills.toJson(),
      'hoursPerWeek': hoursPerWeek,
      'durationWeeks': durationWeeks,
      'openToLearners': openToLearners,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProjectVacancy',
      if (id != null) 'id': id,
      'projectId': projectId,
      'role': role,
      'responsibilities': responsibilities,
      'requiredSkills': requiredSkills.toJson(),
      'niceToHaveSkills': niceToHaveSkills.toJson(),
      'hoursPerWeek': hoursPerWeek,
      'durationWeeks': durationWeeks,
      'openToLearners': openToLearners,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static ProjectVacancyInclude include() {
    return ProjectVacancyInclude._();
  }

  static ProjectVacancyIncludeList includeList({
    _is.WhereExpressionBuilder<ProjectVacancyTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectVacancyTable>? orderBy,
    _is.OrderByListBuilder<ProjectVacancyTable>? orderByList,
    ProjectVacancyInclude? include,
  }) {
    return ProjectVacancyIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProjectVacancy.t),
      orderByList: orderByList?.call(ProjectVacancy.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProjectVacancyImpl extends ProjectVacancy {
  _ProjectVacancyImpl({
    int? id,
    required int projectId,
    required String role,
    required String responsibilities,
    required List<String> requiredSkills,
    required List<String> niceToHaveSkills,
    int? hoursPerWeek,
    int? durationWeeks,
    bool? openToLearners,
    _ixmsapj4.VacancyStatus? status,
    DateTime? createdAt,
  }) : super._(
         id: id,
         projectId: projectId,
         role: role,
         responsibilities: responsibilities,
         requiredSkills: requiredSkills,
         niceToHaveSkills: niceToHaveSkills,
         hoursPerWeek: hoursPerWeek,
         durationWeeks: durationWeeks,
         openToLearners: openToLearners,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ProjectVacancy]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ProjectVacancy copyWith({
    Object? id = _Undefined,
    int? projectId,
    String? role,
    String? responsibilities,
    List<String>? requiredSkills,
    List<String>? niceToHaveSkills,
    int? hoursPerWeek,
    int? durationWeeks,
    bool? openToLearners,
    _ixmsapj4.VacancyStatus? status,
    DateTime? createdAt,
  }) {
    return ProjectVacancy(
      id: id is int? ? id : this.id,
      projectId: projectId ?? this.projectId,
      role: role ?? this.role,
      responsibilities: responsibilities ?? this.responsibilities,
      requiredSkills:
          requiredSkills ?? this.requiredSkills.map((e0) => e0).toList(),
      niceToHaveSkills:
          niceToHaveSkills ?? this.niceToHaveSkills.map((e0) => e0).toList(),
      hoursPerWeek: hoursPerWeek ?? this.hoursPerWeek,
      durationWeeks: durationWeeks ?? this.durationWeeks,
      openToLearners: openToLearners ?? this.openToLearners,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ProjectVacancyUpdateTable extends _is.UpdateTable<ProjectVacancyTable> {
  ProjectVacancyUpdateTable(super.table);

  _is.ColumnValue<int, int> projectId(int value) => _is.ColumnValue(
    table.projectId,
    value,
  );

  _is.ColumnValue<String, String> role(String value) => _is.ColumnValue(
    table.role,
    value,
  );

  _is.ColumnValue<String, String> responsibilities(String value) =>
      _is.ColumnValue(
        table.responsibilities,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> requiredSkills(
    List<String> value,
  ) => _is.ColumnValue(
    table.requiredSkills,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> niceToHaveSkills(
    List<String> value,
  ) => _is.ColumnValue(
    table.niceToHaveSkills,
    value,
  );

  _is.ColumnValue<int, int> hoursPerWeek(int value) => _is.ColumnValue(
    table.hoursPerWeek,
    value,
  );

  _is.ColumnValue<int, int> durationWeeks(int value) => _is.ColumnValue(
    table.durationWeeks,
    value,
  );

  _is.ColumnValue<bool, bool> openToLearners(bool value) => _is.ColumnValue(
    table.openToLearners,
    value,
  );

  _is.ColumnValue<_ixmsapj4.VacancyStatus, _ixmsapj4.VacancyStatus> status(
    _ixmsapj4.VacancyStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ProjectVacancyTable extends _is.Table<int?> {
  ProjectVacancyTable({super.tableRelation})
    : super(tableName: 'project_vacancy') {
    updateTable = ProjectVacancyUpdateTable(this);
    projectId = _is.ColumnInt(
      'projectId',
      this,
    );
    role = _is.ColumnString(
      'role',
      this,
    );
    responsibilities = _is.ColumnString(
      'responsibilities',
      this,
    );
    requiredSkills = _is.ColumnSerializable<List<String>>(
      'requiredSkills',
      this,
    );
    niceToHaveSkills = _is.ColumnSerializable<List<String>>(
      'niceToHaveSkills',
      this,
    );
    hoursPerWeek = _is.ColumnInt(
      'hoursPerWeek',
      this,
      hasDefault: true,
    );
    durationWeeks = _is.ColumnInt(
      'durationWeeks',
      this,
      hasDefault: true,
    );
    openToLearners = _is.ColumnBool(
      'openToLearners',
      this,
      hasDefault: true,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final ProjectVacancyUpdateTable updateTable;

  late final _is.ColumnInt projectId;

  /// e.g. "Flutter developer", "UI/UX designer".
  late final _is.ColumnString role;

  late final _is.ColumnString responsibilities;

  late final _is.ColumnSerializable<List<String>> requiredSkills;

  late final _is.ColumnSerializable<List<String>> niceToHaveSkills;

  late final _is.ColumnInt hoursPerWeek;

  late final _is.ColumnInt durationWeeks;

  /// Whether students still learning the required skills are welcome.
  late final _is.ColumnBool openToLearners;

  late final _is.ColumnEnum<_ixmsapj4.VacancyStatus> status;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    projectId,
    role,
    responsibilities,
    requiredSkills,
    niceToHaveSkills,
    hoursPerWeek,
    durationWeeks,
    openToLearners,
    status,
    createdAt,
  ];
}

class ProjectVacancyInclude extends _is.IncludeObject {
  ProjectVacancyInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ProjectVacancy.t;
}

class ProjectVacancyIncludeList extends _is.IncludeList {
  ProjectVacancyIncludeList._({
    _is.WhereExpressionBuilder<ProjectVacancyTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ProjectVacancy.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ProjectVacancy.t;
}

class ProjectVacancyRepository {
  const ProjectVacancyRepository._();

  /// Returns a list of [ProjectVacancy]s matching the given query parameters.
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
  Future<List<ProjectVacancy>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectVacancyTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectVacancyTable>? orderBy,
    _is.OrderByListBuilder<ProjectVacancyTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ProjectVacancy>(
      where: where?.call(ProjectVacancy.t),
      orderBy: orderBy?.call(ProjectVacancy.t),
      orderByList: orderByList?.call(ProjectVacancy.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [ProjectVacancy] matching the given query parameters.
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
  Future<ProjectVacancy?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectVacancyTable>? where,
    int? offset,
    _is.OrderByBuilder<ProjectVacancyTable>? orderBy,
    _is.OrderByListBuilder<ProjectVacancyTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ProjectVacancy>(
      where: where?.call(ProjectVacancy.t),
      orderBy: orderBy?.call(ProjectVacancy.t),
      orderByList: orderByList?.call(ProjectVacancy.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ProjectVacancy] by its [id] or null if no such row exists.
  Future<ProjectVacancy?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ProjectVacancy>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ProjectVacancy]s in the list and returns the inserted rows.
  ///
  /// The returned [ProjectVacancy]s will have their `id` fields set.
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
  Future<List<ProjectVacancy>> insert(
    _is.DatabaseSession session,
    List<ProjectVacancy> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ProjectVacancy>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ProjectVacancy] and returns the inserted row.
  ///
  /// The returned [ProjectVacancy] will have its `id` field set.
  Future<ProjectVacancy> insertRow(
    _is.DatabaseSession session,
    ProjectVacancy row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ProjectVacancy>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ProjectVacancy]s in the list and returns the resulting rows.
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
  /// The returned [ProjectVacancy]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectVacancy>> upsert(
    _is.DatabaseSession session,
    List<ProjectVacancy> rows, {
    required _is.ColumnSelections<ProjectVacancyTable> conflictColumns,
    _is.ColumnSelections<ProjectVacancyTable>? updateColumns,
    _is.WhereExpressionBuilder<ProjectVacancyTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ProjectVacancy>(
      rows,
      conflictColumns: conflictColumns(ProjectVacancy.t),
      updateColumns: updateColumns?.call(ProjectVacancy.t),
      updateWhere: updateWhere?.call(ProjectVacancy.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ProjectVacancy] and returns the resulting row.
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
  /// The returned [ProjectVacancy] will have its `id` field set.
  Future<ProjectVacancy?> upsertRow(
    _is.DatabaseSession session,
    ProjectVacancy row, {
    required _is.ColumnSelections<ProjectVacancyTable> conflictColumns,
    _is.ColumnSelections<ProjectVacancyTable>? updateColumns,
    _is.WhereExpressionBuilder<ProjectVacancyTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ProjectVacancy>(
      row,
      conflictColumns: conflictColumns(ProjectVacancy.t),
      updateColumns: updateColumns?.call(ProjectVacancy.t),
      updateWhere: updateWhere?.call(ProjectVacancy.t),
      transaction: transaction,
    );
  }

  /// Updates all [ProjectVacancy]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectVacancy>> update(
    _is.DatabaseSession session,
    List<ProjectVacancy> rows, {
    _is.ColumnSelections<ProjectVacancyTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ProjectVacancy>(
      rows,
      columns: columns?.call(ProjectVacancy.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ProjectVacancy]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ProjectVacancy> updateRow(
    _is.DatabaseSession session,
    ProjectVacancy row, {
    _is.ColumnSelections<ProjectVacancyTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ProjectVacancy>(
      row,
      columns: columns?.call(ProjectVacancy.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ProjectVacancy] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ProjectVacancy?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ProjectVacancyUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ProjectVacancy>(
      id,
      columnValues: columnValues(ProjectVacancy.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ProjectVacancy]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectVacancy>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ProjectVacancyUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ProjectVacancyTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectVacancyTable>? orderBy,
    _is.OrderByListBuilder<ProjectVacancyTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ProjectVacancy>(
      columnValues: columnValues(ProjectVacancy.t.updateTable),
      where: where(ProjectVacancy.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProjectVacancy.t),
      orderByList: orderByList?.call(ProjectVacancy.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ProjectVacancy]s in the list and returns the deleted rows.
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
  Future<List<ProjectVacancy>> delete(
    _is.DatabaseSession session,
    List<ProjectVacancy> rows, {
    _is.OrderByBuilder<ProjectVacancyTable>? orderBy,
    _is.OrderByListBuilder<ProjectVacancyTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ProjectVacancy>(
      rows,
      orderBy: orderBy?.call(ProjectVacancy.t),
      orderByList: orderByList?.call(ProjectVacancy.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ProjectVacancy].
  Future<ProjectVacancy> deleteRow(
    _is.DatabaseSession session,
    ProjectVacancy row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ProjectVacancy>(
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
  Future<List<ProjectVacancy>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProjectVacancyTable> where,
    _is.OrderByBuilder<ProjectVacancyTable>? orderBy,
    _is.OrderByListBuilder<ProjectVacancyTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ProjectVacancy>(
      where: where(ProjectVacancy.t),
      orderBy: orderBy?.call(ProjectVacancy.t),
      orderByList: orderByList?.call(ProjectVacancy.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectVacancyTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ProjectVacancy>(
      where: where?.call(ProjectVacancy.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ProjectVacancy] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProjectVacancyTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ProjectVacancy>(
      where: where(ProjectVacancy.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
