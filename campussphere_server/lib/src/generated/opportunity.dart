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
import 'opportunity_type.dart' as _itdbh2xr;

/// A hackathon, competition, internship or workshop (Opportunity Radar).
abstract class Opportunity
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Opportunity._({
    this.id,
    required this.title,
    required this.organizer,
    required this.type,
    required this.domains,
    required this.description,
    required this.eligibility,
    this.officialUrl,
    this.registrationDeadline,
    this.submissionDeadline,
    required this.mode,
    int? teamSizeMin,
    int? teamSizeMax,
    required this.requiredSkills,
    required this.deliverables,
    bool? isSample,
    DateTime? createdAt,
  }) : teamSizeMin = teamSizeMin ?? 1,
       teamSizeMax = teamSizeMax ?? 1,
       isSample = isSample ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory Opportunity({
    int? id,
    required String title,
    required String organizer,
    required _itdbh2xr.OpportunityType type,
    required List<String> domains,
    required String description,
    required String eligibility,
    String? officialUrl,
    DateTime? registrationDeadline,
    DateTime? submissionDeadline,
    required String mode,
    int? teamSizeMin,
    int? teamSizeMax,
    required List<String> requiredSkills,
    required List<String> deliverables,
    bool? isSample,
    DateTime? createdAt,
  }) = _OpportunityImpl;

  factory Opportunity.fromJson(Map<String, dynamic> jsonSerialization) {
    return Opportunity(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      organizer: jsonSerialization['organizer'] as String,
      type: _itdbh2xr.OpportunityType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      domains: _i7teguqh.Protocol().deserialize<List<String>>(
        jsonSerialization['domains'],
      ),
      description: jsonSerialization['description'] as String,
      eligibility: jsonSerialization['eligibility'] as String,
      officialUrl: jsonSerialization['officialUrl'] as String?,
      registrationDeadline: jsonSerialization['registrationDeadline'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['registrationDeadline'],
            ),
      submissionDeadline: jsonSerialization['submissionDeadline'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['submissionDeadline'],
            ),
      mode: jsonSerialization['mode'] as String,
      teamSizeMin: jsonSerialization['teamSizeMin'] as int?,
      teamSizeMax: jsonSerialization['teamSizeMax'] as int?,
      requiredSkills: _i7teguqh.Protocol().deserialize<List<String>>(
        jsonSerialization['requiredSkills'],
      ),
      deliverables: _i7teguqh.Protocol().deserialize<List<String>>(
        jsonSerialization['deliverables'],
      ),
      isSample: jsonSerialization['isSample'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isSample']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = OpportunityTable();

  static const db = OpportunityRepository._();

  @override
  int? id;

  String title;

  String organizer;

  _itdbh2xr.OpportunityType type;

  List<String> domains;

  String description;

  String eligibility;

  String? officialUrl;

  DateTime? registrationDeadline;

  DateTime? submissionDeadline;

  /// "Online", "Offline" or "Hybrid", plus location where relevant.
  String mode;

  int teamSizeMin;

  int teamSizeMax;

  List<String> requiredSkills;

  /// Submission items the organizer asks for, e.g. "Demo video".
  List<String> deliverables;

  /// Sample listings carry illustrative dates for the demo; the app tells
  /// students to confirm details on the official site.
  bool isSample;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Opportunity]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Opportunity copyWith({
    int? id,
    String? title,
    String? organizer,
    _itdbh2xr.OpportunityType? type,
    List<String>? domains,
    String? description,
    String? eligibility,
    String? officialUrl,
    DateTime? registrationDeadline,
    DateTime? submissionDeadline,
    String? mode,
    int? teamSizeMin,
    int? teamSizeMax,
    List<String>? requiredSkills,
    List<String>? deliverables,
    bool? isSample,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Opportunity',
      if (id != null) 'id': id,
      'title': title,
      'organizer': organizer,
      'type': type.toJson(),
      'domains': domains.toJson(),
      'description': description,
      'eligibility': eligibility,
      if (officialUrl != null) 'officialUrl': officialUrl,
      if (registrationDeadline != null)
        'registrationDeadline': registrationDeadline?.toJson(),
      if (submissionDeadline != null)
        'submissionDeadline': submissionDeadline?.toJson(),
      'mode': mode,
      'teamSizeMin': teamSizeMin,
      'teamSizeMax': teamSizeMax,
      'requiredSkills': requiredSkills.toJson(),
      'deliverables': deliverables.toJson(),
      'isSample': isSample,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Opportunity',
      if (id != null) 'id': id,
      'title': title,
      'organizer': organizer,
      'type': type.toJson(),
      'domains': domains.toJson(),
      'description': description,
      'eligibility': eligibility,
      if (officialUrl != null) 'officialUrl': officialUrl,
      if (registrationDeadline != null)
        'registrationDeadline': registrationDeadline?.toJson(),
      if (submissionDeadline != null)
        'submissionDeadline': submissionDeadline?.toJson(),
      'mode': mode,
      'teamSizeMin': teamSizeMin,
      'teamSizeMax': teamSizeMax,
      'requiredSkills': requiredSkills.toJson(),
      'deliverables': deliverables.toJson(),
      'isSample': isSample,
      'createdAt': createdAt.toJson(),
    };
  }

  static OpportunityInclude include() {
    return OpportunityInclude._();
  }

  static OpportunityIncludeList includeList({
    _is.WhereExpressionBuilder<OpportunityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OpportunityTable>? orderBy,
    _is.OrderByListBuilder<OpportunityTable>? orderByList,
    OpportunityInclude? include,
  }) {
    return OpportunityIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Opportunity.t),
      orderByList: orderByList?.call(Opportunity.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OpportunityImpl extends Opportunity {
  _OpportunityImpl({
    int? id,
    required String title,
    required String organizer,
    required _itdbh2xr.OpportunityType type,
    required List<String> domains,
    required String description,
    required String eligibility,
    String? officialUrl,
    DateTime? registrationDeadline,
    DateTime? submissionDeadline,
    required String mode,
    int? teamSizeMin,
    int? teamSizeMax,
    required List<String> requiredSkills,
    required List<String> deliverables,
    bool? isSample,
    DateTime? createdAt,
  }) : super._(
         id: id,
         title: title,
         organizer: organizer,
         type: type,
         domains: domains,
         description: description,
         eligibility: eligibility,
         officialUrl: officialUrl,
         registrationDeadline: registrationDeadline,
         submissionDeadline: submissionDeadline,
         mode: mode,
         teamSizeMin: teamSizeMin,
         teamSizeMax: teamSizeMax,
         requiredSkills: requiredSkills,
         deliverables: deliverables,
         isSample: isSample,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Opportunity]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Opportunity copyWith({
    Object? id = _Undefined,
    String? title,
    String? organizer,
    _itdbh2xr.OpportunityType? type,
    List<String>? domains,
    String? description,
    String? eligibility,
    Object? officialUrl = _Undefined,
    Object? registrationDeadline = _Undefined,
    Object? submissionDeadline = _Undefined,
    String? mode,
    int? teamSizeMin,
    int? teamSizeMax,
    List<String>? requiredSkills,
    List<String>? deliverables,
    bool? isSample,
    DateTime? createdAt,
  }) {
    return Opportunity(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      organizer: organizer ?? this.organizer,
      type: type ?? this.type,
      domains: domains ?? this.domains.map((e0) => e0).toList(),
      description: description ?? this.description,
      eligibility: eligibility ?? this.eligibility,
      officialUrl: officialUrl is String? ? officialUrl : this.officialUrl,
      registrationDeadline: registrationDeadline is DateTime?
          ? registrationDeadline
          : this.registrationDeadline,
      submissionDeadline: submissionDeadline is DateTime?
          ? submissionDeadline
          : this.submissionDeadline,
      mode: mode ?? this.mode,
      teamSizeMin: teamSizeMin ?? this.teamSizeMin,
      teamSizeMax: teamSizeMax ?? this.teamSizeMax,
      requiredSkills:
          requiredSkills ?? this.requiredSkills.map((e0) => e0).toList(),
      deliverables: deliverables ?? this.deliverables.map((e0) => e0).toList(),
      isSample: isSample ?? this.isSample,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class OpportunityUpdateTable extends _is.UpdateTable<OpportunityTable> {
  OpportunityUpdateTable(super.table);

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> organizer(String value) => _is.ColumnValue(
    table.organizer,
    value,
  );

  _is.ColumnValue<_itdbh2xr.OpportunityType, _itdbh2xr.OpportunityType> type(
    _itdbh2xr.OpportunityType value,
  ) => _is.ColumnValue(
    table.type,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> domains(List<String> value) =>
      _is.ColumnValue(
        table.domains,
        value,
      );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> eligibility(String value) => _is.ColumnValue(
    table.eligibility,
    value,
  );

  _is.ColumnValue<String, String> officialUrl(String? value) => _is.ColumnValue(
    table.officialUrl,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> registrationDeadline(DateTime? value) =>
      _is.ColumnValue(
        table.registrationDeadline,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> submissionDeadline(DateTime? value) =>
      _is.ColumnValue(
        table.submissionDeadline,
        value,
      );

  _is.ColumnValue<String, String> mode(String value) => _is.ColumnValue(
    table.mode,
    value,
  );

  _is.ColumnValue<int, int> teamSizeMin(int value) => _is.ColumnValue(
    table.teamSizeMin,
    value,
  );

  _is.ColumnValue<int, int> teamSizeMax(int value) => _is.ColumnValue(
    table.teamSizeMax,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> requiredSkills(
    List<String> value,
  ) => _is.ColumnValue(
    table.requiredSkills,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> deliverables(
    List<String> value,
  ) => _is.ColumnValue(
    table.deliverables,
    value,
  );

  _is.ColumnValue<bool, bool> isSample(bool value) => _is.ColumnValue(
    table.isSample,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class OpportunityTable extends _is.Table<int?> {
  OpportunityTable({super.tableRelation}) : super(tableName: 'opportunity') {
    updateTable = OpportunityUpdateTable(this);
    title = _is.ColumnString(
      'title',
      this,
    );
    organizer = _is.ColumnString(
      'organizer',
      this,
    );
    type = _is.ColumnEnum(
      'type',
      this,
      _is.EnumSerialization.byName,
    );
    domains = _is.ColumnSerializable<List<String>>(
      'domains',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    eligibility = _is.ColumnString(
      'eligibility',
      this,
    );
    officialUrl = _is.ColumnString(
      'officialUrl',
      this,
    );
    registrationDeadline = _is.ColumnDateTime(
      'registrationDeadline',
      this,
    );
    submissionDeadline = _is.ColumnDateTime(
      'submissionDeadline',
      this,
    );
    mode = _is.ColumnString(
      'mode',
      this,
    );
    teamSizeMin = _is.ColumnInt(
      'teamSizeMin',
      this,
      hasDefault: true,
    );
    teamSizeMax = _is.ColumnInt(
      'teamSizeMax',
      this,
      hasDefault: true,
    );
    requiredSkills = _is.ColumnSerializable<List<String>>(
      'requiredSkills',
      this,
    );
    deliverables = _is.ColumnSerializable<List<String>>(
      'deliverables',
      this,
    );
    isSample = _is.ColumnBool(
      'isSample',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final OpportunityUpdateTable updateTable;

  late final _is.ColumnString title;

  late final _is.ColumnString organizer;

  late final _is.ColumnEnum<_itdbh2xr.OpportunityType> type;

  late final _is.ColumnSerializable<List<String>> domains;

  late final _is.ColumnString description;

  late final _is.ColumnString eligibility;

  late final _is.ColumnString officialUrl;

  late final _is.ColumnDateTime registrationDeadline;

  late final _is.ColumnDateTime submissionDeadline;

  /// "Online", "Offline" or "Hybrid", plus location where relevant.
  late final _is.ColumnString mode;

  late final _is.ColumnInt teamSizeMin;

  late final _is.ColumnInt teamSizeMax;

  late final _is.ColumnSerializable<List<String>> requiredSkills;

  /// Submission items the organizer asks for, e.g. "Demo video".
  late final _is.ColumnSerializable<List<String>> deliverables;

  /// Sample listings carry illustrative dates for the demo; the app tells
  /// students to confirm details on the official site.
  late final _is.ColumnBool isSample;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    title,
    organizer,
    type,
    domains,
    description,
    eligibility,
    officialUrl,
    registrationDeadline,
    submissionDeadline,
    mode,
    teamSizeMin,
    teamSizeMax,
    requiredSkills,
    deliverables,
    isSample,
    createdAt,
  ];
}

class OpportunityInclude extends _is.IncludeObject {
  OpportunityInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Opportunity.t;
}

class OpportunityIncludeList extends _is.IncludeList {
  OpportunityIncludeList._({
    _is.WhereExpressionBuilder<OpportunityTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Opportunity.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Opportunity.t;
}

class OpportunityRepository {
  const OpportunityRepository._();

  /// Returns a list of [Opportunity]s matching the given query parameters.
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
  Future<List<Opportunity>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OpportunityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OpportunityTable>? orderBy,
    _is.OrderByListBuilder<OpportunityTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Opportunity>(
      where: where?.call(Opportunity.t),
      orderBy: orderBy?.call(Opportunity.t),
      orderByList: orderByList?.call(Opportunity.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Opportunity] matching the given query parameters.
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
  Future<Opportunity?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OpportunityTable>? where,
    int? offset,
    _is.OrderByBuilder<OpportunityTable>? orderBy,
    _is.OrderByListBuilder<OpportunityTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Opportunity>(
      where: where?.call(Opportunity.t),
      orderBy: orderBy?.call(Opportunity.t),
      orderByList: orderByList?.call(Opportunity.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Opportunity] by its [id] or null if no such row exists.
  Future<Opportunity?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Opportunity>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Opportunity]s in the list and returns the inserted rows.
  ///
  /// The returned [Opportunity]s will have their `id` fields set.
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
  Future<List<Opportunity>> insert(
    _is.DatabaseSession session,
    List<Opportunity> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Opportunity>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Opportunity] and returns the inserted row.
  ///
  /// The returned [Opportunity] will have its `id` field set.
  Future<Opportunity> insertRow(
    _is.DatabaseSession session,
    Opportunity row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Opportunity>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Opportunity]s in the list and returns the resulting rows.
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
  /// The returned [Opportunity]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Opportunity>> upsert(
    _is.DatabaseSession session,
    List<Opportunity> rows, {
    required _is.ColumnSelections<OpportunityTable> conflictColumns,
    _is.ColumnSelections<OpportunityTable>? updateColumns,
    _is.WhereExpressionBuilder<OpportunityTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Opportunity>(
      rows,
      conflictColumns: conflictColumns(Opportunity.t),
      updateColumns: updateColumns?.call(Opportunity.t),
      updateWhere: updateWhere?.call(Opportunity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Opportunity] and returns the resulting row.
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
  /// The returned [Opportunity] will have its `id` field set.
  Future<Opportunity?> upsertRow(
    _is.DatabaseSession session,
    Opportunity row, {
    required _is.ColumnSelections<OpportunityTable> conflictColumns,
    _is.ColumnSelections<OpportunityTable>? updateColumns,
    _is.WhereExpressionBuilder<OpportunityTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Opportunity>(
      row,
      conflictColumns: conflictColumns(Opportunity.t),
      updateColumns: updateColumns?.call(Opportunity.t),
      updateWhere: updateWhere?.call(Opportunity.t),
      transaction: transaction,
    );
  }

  /// Updates all [Opportunity]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Opportunity>> update(
    _is.DatabaseSession session,
    List<Opportunity> rows, {
    _is.ColumnSelections<OpportunityTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Opportunity>(
      rows,
      columns: columns?.call(Opportunity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Opportunity]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Opportunity> updateRow(
    _is.DatabaseSession session,
    Opportunity row, {
    _is.ColumnSelections<OpportunityTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Opportunity>(
      row,
      columns: columns?.call(Opportunity.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Opportunity] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Opportunity?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<OpportunityUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Opportunity>(
      id,
      columnValues: columnValues(Opportunity.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Opportunity]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Opportunity>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<OpportunityUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<OpportunityTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OpportunityTable>? orderBy,
    _is.OrderByListBuilder<OpportunityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Opportunity>(
      columnValues: columnValues(Opportunity.t.updateTable),
      where: where(Opportunity.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Opportunity.t),
      orderByList: orderByList?.call(Opportunity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Opportunity]s in the list and returns the deleted rows.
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
  Future<List<Opportunity>> delete(
    _is.DatabaseSession session,
    List<Opportunity> rows, {
    _is.OrderByBuilder<OpportunityTable>? orderBy,
    _is.OrderByListBuilder<OpportunityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Opportunity>(
      rows,
      orderBy: orderBy?.call(Opportunity.t),
      orderByList: orderByList?.call(Opportunity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Opportunity].
  Future<Opportunity> deleteRow(
    _is.DatabaseSession session,
    Opportunity row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Opportunity>(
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
  Future<List<Opportunity>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OpportunityTable> where,
    _is.OrderByBuilder<OpportunityTable>? orderBy,
    _is.OrderByListBuilder<OpportunityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Opportunity>(
      where: where(Opportunity.t),
      orderBy: orderBy?.call(Opportunity.t),
      orderByList: orderByList?.call(Opportunity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OpportunityTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Opportunity>(
      where: where?.call(Opportunity.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Opportunity] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OpportunityTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Opportunity>(
      where: where(Opportunity.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
