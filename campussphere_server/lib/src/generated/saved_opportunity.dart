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
import 'tracking_status.dart' as _id6ff1sp;

abstract class SavedOpportunity
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  SavedOpportunity._({
    this.id,
    required this.profileId,
    required this.opportunityId,
    _id6ff1sp.TrackingStatus? status,
    DateTime? savedAt,
  }) : status = status ?? _id6ff1sp.TrackingStatus.saved,
       savedAt = savedAt ?? DateTime.now();

  factory SavedOpportunity({
    int? id,
    required int profileId,
    required int opportunityId,
    _id6ff1sp.TrackingStatus? status,
    DateTime? savedAt,
  }) = _SavedOpportunityImpl;

  factory SavedOpportunity.fromJson(Map<String, dynamic> jsonSerialization) {
    return SavedOpportunity(
      id: jsonSerialization['id'] as int?,
      profileId: jsonSerialization['profileId'] as int,
      opportunityId: jsonSerialization['opportunityId'] as int,
      status: jsonSerialization['status'] == null
          ? null
          : _id6ff1sp.TrackingStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      savedAt: jsonSerialization['savedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['savedAt']),
    );
  }

  static final t = SavedOpportunityTable();

  static const db = SavedOpportunityRepository._();

  @override
  int? id;

  int profileId;

  int opportunityId;

  _id6ff1sp.TrackingStatus status;

  DateTime savedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [SavedOpportunity]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SavedOpportunity copyWith({
    int? id,
    int? profileId,
    int? opportunityId,
    _id6ff1sp.TrackingStatus? status,
    DateTime? savedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SavedOpportunity',
      if (id != null) 'id': id,
      'profileId': profileId,
      'opportunityId': opportunityId,
      'status': status.toJson(),
      'savedAt': savedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SavedOpportunity',
      if (id != null) 'id': id,
      'profileId': profileId,
      'opportunityId': opportunityId,
      'status': status.toJson(),
      'savedAt': savedAt.toJson(),
    };
  }

  static SavedOpportunityInclude include() {
    return SavedOpportunityInclude._();
  }

  static SavedOpportunityIncludeList includeList({
    _is.WhereExpressionBuilder<SavedOpportunityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SavedOpportunityTable>? orderBy,
    _is.OrderByListBuilder<SavedOpportunityTable>? orderByList,
    SavedOpportunityInclude? include,
  }) {
    return SavedOpportunityIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SavedOpportunity.t),
      orderByList: orderByList?.call(SavedOpportunity.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SavedOpportunityImpl extends SavedOpportunity {
  _SavedOpportunityImpl({
    int? id,
    required int profileId,
    required int opportunityId,
    _id6ff1sp.TrackingStatus? status,
    DateTime? savedAt,
  }) : super._(
         id: id,
         profileId: profileId,
         opportunityId: opportunityId,
         status: status,
         savedAt: savedAt,
       );

  /// Returns a shallow copy of this [SavedOpportunity]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SavedOpportunity copyWith({
    Object? id = _Undefined,
    int? profileId,
    int? opportunityId,
    _id6ff1sp.TrackingStatus? status,
    DateTime? savedAt,
  }) {
    return SavedOpportunity(
      id: id is int? ? id : this.id,
      profileId: profileId ?? this.profileId,
      opportunityId: opportunityId ?? this.opportunityId,
      status: status ?? this.status,
      savedAt: savedAt ?? this.savedAt,
    );
  }
}

class SavedOpportunityUpdateTable
    extends _is.UpdateTable<SavedOpportunityTable> {
  SavedOpportunityUpdateTable(super.table);

  _is.ColumnValue<int, int> profileId(int value) => _is.ColumnValue(
    table.profileId,
    value,
  );

  _is.ColumnValue<int, int> opportunityId(int value) => _is.ColumnValue(
    table.opportunityId,
    value,
  );

  _is.ColumnValue<_id6ff1sp.TrackingStatus, _id6ff1sp.TrackingStatus> status(
    _id6ff1sp.TrackingStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> savedAt(DateTime value) =>
      _is.ColumnValue(
        table.savedAt,
        value,
      );
}

class SavedOpportunityTable extends _is.Table<int?> {
  SavedOpportunityTable({super.tableRelation})
    : super(tableName: 'saved_opportunity') {
    updateTable = SavedOpportunityUpdateTable(this);
    profileId = _is.ColumnInt(
      'profileId',
      this,
    );
    opportunityId = _is.ColumnInt(
      'opportunityId',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    savedAt = _is.ColumnDateTime(
      'savedAt',
      this,
      hasDefault: true,
    );
  }

  late final SavedOpportunityUpdateTable updateTable;

  late final _is.ColumnInt profileId;

  late final _is.ColumnInt opportunityId;

  late final _is.ColumnEnum<_id6ff1sp.TrackingStatus> status;

  late final _is.ColumnDateTime savedAt;

  @override
  List<_is.Column> get columns => [
    id,
    profileId,
    opportunityId,
    status,
    savedAt,
  ];
}

class SavedOpportunityInclude extends _is.IncludeObject {
  SavedOpportunityInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => SavedOpportunity.t;
}

class SavedOpportunityIncludeList extends _is.IncludeList {
  SavedOpportunityIncludeList._({
    _is.WhereExpressionBuilder<SavedOpportunityTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SavedOpportunity.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => SavedOpportunity.t;
}

class SavedOpportunityRepository {
  const SavedOpportunityRepository._();

  /// Returns a list of [SavedOpportunity]s matching the given query parameters.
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
  Future<List<SavedOpportunity>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SavedOpportunityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SavedOpportunityTable>? orderBy,
    _is.OrderByListBuilder<SavedOpportunityTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<SavedOpportunity>(
      where: where?.call(SavedOpportunity.t),
      orderBy: orderBy?.call(SavedOpportunity.t),
      orderByList: orderByList?.call(SavedOpportunity.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [SavedOpportunity] matching the given query parameters.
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
  Future<SavedOpportunity?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SavedOpportunityTable>? where,
    int? offset,
    _is.OrderByBuilder<SavedOpportunityTable>? orderBy,
    _is.OrderByListBuilder<SavedOpportunityTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<SavedOpportunity>(
      where: where?.call(SavedOpportunity.t),
      orderBy: orderBy?.call(SavedOpportunity.t),
      orderByList: orderByList?.call(SavedOpportunity.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [SavedOpportunity] by its [id] or null if no such row exists.
  Future<SavedOpportunity?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<SavedOpportunity>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [SavedOpportunity]s in the list and returns the inserted rows.
  ///
  /// The returned [SavedOpportunity]s will have their `id` fields set.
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
  Future<List<SavedOpportunity>> insert(
    _is.DatabaseSession session,
    List<SavedOpportunity> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<SavedOpportunity>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [SavedOpportunity] and returns the inserted row.
  ///
  /// The returned [SavedOpportunity] will have its `id` field set.
  Future<SavedOpportunity> insertRow(
    _is.DatabaseSession session,
    SavedOpportunity row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<SavedOpportunity>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [SavedOpportunity]s in the list and returns the resulting rows.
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
  /// The returned [SavedOpportunity]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SavedOpportunity>> upsert(
    _is.DatabaseSession session,
    List<SavedOpportunity> rows, {
    required _is.ColumnSelections<SavedOpportunityTable> conflictColumns,
    _is.ColumnSelections<SavedOpportunityTable>? updateColumns,
    _is.WhereExpressionBuilder<SavedOpportunityTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<SavedOpportunity>(
      rows,
      conflictColumns: conflictColumns(SavedOpportunity.t),
      updateColumns: updateColumns?.call(SavedOpportunity.t),
      updateWhere: updateWhere?.call(SavedOpportunity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [SavedOpportunity] and returns the resulting row.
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
  /// The returned [SavedOpportunity] will have its `id` field set.
  Future<SavedOpportunity?> upsertRow(
    _is.DatabaseSession session,
    SavedOpportunity row, {
    required _is.ColumnSelections<SavedOpportunityTable> conflictColumns,
    _is.ColumnSelections<SavedOpportunityTable>? updateColumns,
    _is.WhereExpressionBuilder<SavedOpportunityTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<SavedOpportunity>(
      row,
      conflictColumns: conflictColumns(SavedOpportunity.t),
      updateColumns: updateColumns?.call(SavedOpportunity.t),
      updateWhere: updateWhere?.call(SavedOpportunity.t),
      transaction: transaction,
    );
  }

  /// Updates all [SavedOpportunity]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SavedOpportunity>> update(
    _is.DatabaseSession session,
    List<SavedOpportunity> rows, {
    _is.ColumnSelections<SavedOpportunityTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<SavedOpportunity>(
      rows,
      columns: columns?.call(SavedOpportunity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [SavedOpportunity]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SavedOpportunity> updateRow(
    _is.DatabaseSession session,
    SavedOpportunity row, {
    _is.ColumnSelections<SavedOpportunityTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<SavedOpportunity>(
      row,
      columns: columns?.call(SavedOpportunity.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SavedOpportunity] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SavedOpportunity?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<SavedOpportunityUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<SavedOpportunity>(
      id,
      columnValues: columnValues(SavedOpportunity.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SavedOpportunity]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SavedOpportunity>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SavedOpportunityUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<SavedOpportunityTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SavedOpportunityTable>? orderBy,
    _is.OrderByListBuilder<SavedOpportunityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<SavedOpportunity>(
      columnValues: columnValues(SavedOpportunity.t.updateTable),
      where: where(SavedOpportunity.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SavedOpportunity.t),
      orderByList: orderByList?.call(SavedOpportunity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [SavedOpportunity]s in the list and returns the deleted rows.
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
  Future<List<SavedOpportunity>> delete(
    _is.DatabaseSession session,
    List<SavedOpportunity> rows, {
    _is.OrderByBuilder<SavedOpportunityTable>? orderBy,
    _is.OrderByListBuilder<SavedOpportunityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<SavedOpportunity>(
      rows,
      orderBy: orderBy?.call(SavedOpportunity.t),
      orderByList: orderByList?.call(SavedOpportunity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [SavedOpportunity].
  Future<SavedOpportunity> deleteRow(
    _is.DatabaseSession session,
    SavedOpportunity row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SavedOpportunity>(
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
  Future<List<SavedOpportunity>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SavedOpportunityTable> where,
    _is.OrderByBuilder<SavedOpportunityTable>? orderBy,
    _is.OrderByListBuilder<SavedOpportunityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<SavedOpportunity>(
      where: where(SavedOpportunity.t),
      orderBy: orderBy?.call(SavedOpportunity.t),
      orderByList: orderByList?.call(SavedOpportunity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SavedOpportunityTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<SavedOpportunity>(
      where: where?.call(SavedOpportunity.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [SavedOpportunity] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SavedOpportunityTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<SavedOpportunity>(
      where: where(SavedOpportunity.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
