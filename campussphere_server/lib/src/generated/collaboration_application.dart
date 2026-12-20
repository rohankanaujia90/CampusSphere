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
import 'application_status.dart' as _i2bp8qun;

abstract class CollaborationApplication
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CollaborationApplication._({
    this.id,
    required this.vacancyId,
    required this.applicantId,
    required this.message,
    this.portfolioUrl,
    _i2bp8qun.ApplicationStatus? status,
    DateTime? createdAt,
    this.decidedAt,
  }) : status = status ?? _i2bp8qun.ApplicationStatus.pending,
       createdAt = createdAt ?? DateTime.now();

  factory CollaborationApplication({
    int? id,
    required int vacancyId,
    required int applicantId,
    required String message,
    String? portfolioUrl,
    _i2bp8qun.ApplicationStatus? status,
    DateTime? createdAt,
    DateTime? decidedAt,
  }) = _CollaborationApplicationImpl;

  factory CollaborationApplication.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CollaborationApplication(
      id: jsonSerialization['id'] as int?,
      vacancyId: jsonSerialization['vacancyId'] as int,
      applicantId: jsonSerialization['applicantId'] as int,
      message: jsonSerialization['message'] as String,
      portfolioUrl: jsonSerialization['portfolioUrl'] as String?,
      status: jsonSerialization['status'] == null
          ? null
          : _i2bp8qun.ApplicationStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      decidedAt: jsonSerialization['decidedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['decidedAt']),
    );
  }

  static final t = CollaborationApplicationTable();

  static const db = CollaborationApplicationRepository._();

  @override
  int? id;

  int vacancyId;

  int applicantId;

  String message;

  String? portfolioUrl;

  _i2bp8qun.ApplicationStatus status;

  DateTime createdAt;

  DateTime? decidedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CollaborationApplication]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CollaborationApplication copyWith({
    int? id,
    int? vacancyId,
    int? applicantId,
    String? message,
    String? portfolioUrl,
    _i2bp8qun.ApplicationStatus? status,
    DateTime? createdAt,
    DateTime? decidedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CollaborationApplication',
      if (id != null) 'id': id,
      'vacancyId': vacancyId,
      'applicantId': applicantId,
      'message': message,
      if (portfolioUrl != null) 'portfolioUrl': portfolioUrl,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      if (decidedAt != null) 'decidedAt': decidedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CollaborationApplication',
      if (id != null) 'id': id,
      'vacancyId': vacancyId,
      'applicantId': applicantId,
      'message': message,
      if (portfolioUrl != null) 'portfolioUrl': portfolioUrl,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      if (decidedAt != null) 'decidedAt': decidedAt?.toJson(),
    };
  }

  static CollaborationApplicationInclude include() {
    return CollaborationApplicationInclude._();
  }

  static CollaborationApplicationIncludeList includeList({
    _is.WhereExpressionBuilder<CollaborationApplicationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CollaborationApplicationTable>? orderBy,
    _is.OrderByListBuilder<CollaborationApplicationTable>? orderByList,
    CollaborationApplicationInclude? include,
  }) {
    return CollaborationApplicationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CollaborationApplication.t),
      orderByList: orderByList?.call(CollaborationApplication.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CollaborationApplicationImpl extends CollaborationApplication {
  _CollaborationApplicationImpl({
    int? id,
    required int vacancyId,
    required int applicantId,
    required String message,
    String? portfolioUrl,
    _i2bp8qun.ApplicationStatus? status,
    DateTime? createdAt,
    DateTime? decidedAt,
  }) : super._(
         id: id,
         vacancyId: vacancyId,
         applicantId: applicantId,
         message: message,
         portfolioUrl: portfolioUrl,
         status: status,
         createdAt: createdAt,
         decidedAt: decidedAt,
       );

  /// Returns a shallow copy of this [CollaborationApplication]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CollaborationApplication copyWith({
    Object? id = _Undefined,
    int? vacancyId,
    int? applicantId,
    String? message,
    Object? portfolioUrl = _Undefined,
    _i2bp8qun.ApplicationStatus? status,
    DateTime? createdAt,
    Object? decidedAt = _Undefined,
  }) {
    return CollaborationApplication(
      id: id is int? ? id : this.id,
      vacancyId: vacancyId ?? this.vacancyId,
      applicantId: applicantId ?? this.applicantId,
      message: message ?? this.message,
      portfolioUrl: portfolioUrl is String? ? portfolioUrl : this.portfolioUrl,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      decidedAt: decidedAt is DateTime? ? decidedAt : this.decidedAt,
    );
  }
}

class CollaborationApplicationUpdateTable
    extends _is.UpdateTable<CollaborationApplicationTable> {
  CollaborationApplicationUpdateTable(super.table);

  _is.ColumnValue<int, int> vacancyId(int value) => _is.ColumnValue(
    table.vacancyId,
    value,
  );

  _is.ColumnValue<int, int> applicantId(int value) => _is.ColumnValue(
    table.applicantId,
    value,
  );

  _is.ColumnValue<String, String> message(String value) => _is.ColumnValue(
    table.message,
    value,
  );

  _is.ColumnValue<String, String> portfolioUrl(String? value) =>
      _is.ColumnValue(
        table.portfolioUrl,
        value,
      );

  _is.ColumnValue<_i2bp8qun.ApplicationStatus, _i2bp8qun.ApplicationStatus>
  status(_i2bp8qun.ApplicationStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> decidedAt(DateTime? value) =>
      _is.ColumnValue(
        table.decidedAt,
        value,
      );
}

class CollaborationApplicationTable extends _is.Table<int?> {
  CollaborationApplicationTable({super.tableRelation})
    : super(tableName: 'collaboration_application') {
    updateTable = CollaborationApplicationUpdateTable(this);
    vacancyId = _is.ColumnInt(
      'vacancyId',
      this,
    );
    applicantId = _is.ColumnInt(
      'applicantId',
      this,
    );
    message = _is.ColumnString(
      'message',
      this,
    );
    portfolioUrl = _is.ColumnString(
      'portfolioUrl',
      this,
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
    decidedAt = _is.ColumnDateTime(
      'decidedAt',
      this,
    );
  }

  late final CollaborationApplicationUpdateTable updateTable;

  late final _is.ColumnInt vacancyId;

  late final _is.ColumnInt applicantId;

  late final _is.ColumnString message;

  late final _is.ColumnString portfolioUrl;

  late final _is.ColumnEnum<_i2bp8qun.ApplicationStatus> status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime decidedAt;

  @override
  List<_is.Column> get columns => [
    id,
    vacancyId,
    applicantId,
    message,
    portfolioUrl,
    status,
    createdAt,
    decidedAt,
  ];
}

class CollaborationApplicationInclude extends _is.IncludeObject {
  CollaborationApplicationInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CollaborationApplication.t;
}

class CollaborationApplicationIncludeList extends _is.IncludeList {
  CollaborationApplicationIncludeList._({
    _is.WhereExpressionBuilder<CollaborationApplicationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CollaborationApplication.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CollaborationApplication.t;
}

class CollaborationApplicationRepository {
  const CollaborationApplicationRepository._();

  /// Returns a list of [CollaborationApplication]s matching the given query parameters.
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
  Future<List<CollaborationApplication>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CollaborationApplicationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CollaborationApplicationTable>? orderBy,
    _is.OrderByListBuilder<CollaborationApplicationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CollaborationApplication>(
      where: where?.call(CollaborationApplication.t),
      orderBy: orderBy?.call(CollaborationApplication.t),
      orderByList: orderByList?.call(CollaborationApplication.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [CollaborationApplication] matching the given query parameters.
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
  Future<CollaborationApplication?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CollaborationApplicationTable>? where,
    int? offset,
    _is.OrderByBuilder<CollaborationApplicationTable>? orderBy,
    _is.OrderByListBuilder<CollaborationApplicationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CollaborationApplication>(
      where: where?.call(CollaborationApplication.t),
      orderBy: orderBy?.call(CollaborationApplication.t),
      orderByList: orderByList?.call(CollaborationApplication.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CollaborationApplication] by its [id] or null if no such row exists.
  Future<CollaborationApplication?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CollaborationApplication>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CollaborationApplication]s in the list and returns the inserted rows.
  ///
  /// The returned [CollaborationApplication]s will have their `id` fields set.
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
  Future<List<CollaborationApplication>> insert(
    _is.DatabaseSession session,
    List<CollaborationApplication> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CollaborationApplication>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CollaborationApplication] and returns the inserted row.
  ///
  /// The returned [CollaborationApplication] will have its `id` field set.
  Future<CollaborationApplication> insertRow(
    _is.DatabaseSession session,
    CollaborationApplication row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CollaborationApplication>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CollaborationApplication]s in the list and returns the resulting rows.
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
  /// The returned [CollaborationApplication]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CollaborationApplication>> upsert(
    _is.DatabaseSession session,
    List<CollaborationApplication> rows, {
    required _is.ColumnSelections<CollaborationApplicationTable>
    conflictColumns,
    _is.ColumnSelections<CollaborationApplicationTable>? updateColumns,
    _is.WhereExpressionBuilder<CollaborationApplicationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CollaborationApplication>(
      rows,
      conflictColumns: conflictColumns(CollaborationApplication.t),
      updateColumns: updateColumns?.call(CollaborationApplication.t),
      updateWhere: updateWhere?.call(CollaborationApplication.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CollaborationApplication] and returns the resulting row.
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
  /// The returned [CollaborationApplication] will have its `id` field set.
  Future<CollaborationApplication?> upsertRow(
    _is.DatabaseSession session,
    CollaborationApplication row, {
    required _is.ColumnSelections<CollaborationApplicationTable>
    conflictColumns,
    _is.ColumnSelections<CollaborationApplicationTable>? updateColumns,
    _is.WhereExpressionBuilder<CollaborationApplicationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CollaborationApplication>(
      row,
      conflictColumns: conflictColumns(CollaborationApplication.t),
      updateColumns: updateColumns?.call(CollaborationApplication.t),
      updateWhere: updateWhere?.call(CollaborationApplication.t),
      transaction: transaction,
    );
  }

  /// Updates all [CollaborationApplication]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CollaborationApplication>> update(
    _is.DatabaseSession session,
    List<CollaborationApplication> rows, {
    _is.ColumnSelections<CollaborationApplicationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CollaborationApplication>(
      rows,
      columns: columns?.call(CollaborationApplication.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CollaborationApplication]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CollaborationApplication> updateRow(
    _is.DatabaseSession session,
    CollaborationApplication row, {
    _is.ColumnSelections<CollaborationApplicationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CollaborationApplication>(
      row,
      columns: columns?.call(CollaborationApplication.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CollaborationApplication] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CollaborationApplication?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CollaborationApplicationUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CollaborationApplication>(
      id,
      columnValues: columnValues(CollaborationApplication.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CollaborationApplication]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CollaborationApplication>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CollaborationApplicationUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CollaborationApplicationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CollaborationApplicationTable>? orderBy,
    _is.OrderByListBuilder<CollaborationApplicationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CollaborationApplication>(
      columnValues: columnValues(CollaborationApplication.t.updateTable),
      where: where(CollaborationApplication.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CollaborationApplication.t),
      orderByList: orderByList?.call(CollaborationApplication.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CollaborationApplication]s in the list and returns the deleted rows.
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
  Future<List<CollaborationApplication>> delete(
    _is.DatabaseSession session,
    List<CollaborationApplication> rows, {
    _is.OrderByBuilder<CollaborationApplicationTable>? orderBy,
    _is.OrderByListBuilder<CollaborationApplicationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CollaborationApplication>(
      rows,
      orderBy: orderBy?.call(CollaborationApplication.t),
      orderByList: orderByList?.call(CollaborationApplication.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CollaborationApplication].
  Future<CollaborationApplication> deleteRow(
    _is.DatabaseSession session,
    CollaborationApplication row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CollaborationApplication>(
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
  Future<List<CollaborationApplication>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CollaborationApplicationTable> where,
    _is.OrderByBuilder<CollaborationApplicationTable>? orderBy,
    _is.OrderByListBuilder<CollaborationApplicationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CollaborationApplication>(
      where: where(CollaborationApplication.t),
      orderBy: orderBy?.call(CollaborationApplication.t),
      orderByList: orderByList?.call(CollaborationApplication.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CollaborationApplicationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CollaborationApplication>(
      where: where?.call(CollaborationApplication.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CollaborationApplication] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CollaborationApplicationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CollaborationApplication>(
      where: where(CollaborationApplication.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
