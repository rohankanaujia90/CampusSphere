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
import 'project_stage.dart' as _ipte9d19;

/// A student project, including its Project DNA (stack, stage, skills,
/// commitment) used for matching.
abstract class Project
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Project._({
    this.id,
    required this.ownerId,
    required this.title,
    required this.tagline,
    required this.description,
    required this.category,
    required this.techStack,
    required this.requiredSkills,
    required this.stage,
    int? teamSize,
    int? weeklyCommitmentHours,
    required this.contributionTypes,
    this.repoUrl,
    this.demoUrl,
    int? coverStyle,
    int? likeCount,
    int? commentCount,
    bool? isSample,
    DateTime? createdAt,
  }) : teamSize = teamSize ?? 1,
       weeklyCommitmentHours = weeklyCommitmentHours ?? 5,
       coverStyle = coverStyle ?? 0,
       likeCount = likeCount ?? 0,
       commentCount = commentCount ?? 0,
       isSample = isSample ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory Project({
    int? id,
    required int ownerId,
    required String title,
    required String tagline,
    required String description,
    required String category,
    required List<String> techStack,
    required List<String> requiredSkills,
    required _ipte9d19.ProjectStage stage,
    int? teamSize,
    int? weeklyCommitmentHours,
    required List<String> contributionTypes,
    String? repoUrl,
    String? demoUrl,
    int? coverStyle,
    int? likeCount,
    int? commentCount,
    bool? isSample,
    DateTime? createdAt,
  }) = _ProjectImpl;

  factory Project.fromJson(Map<String, dynamic> jsonSerialization) {
    return Project(
      id: jsonSerialization['id'] as int?,
      ownerId: jsonSerialization['ownerId'] as int,
      title: jsonSerialization['title'] as String,
      tagline: jsonSerialization['tagline'] as String,
      description: jsonSerialization['description'] as String,
      category: jsonSerialization['category'] as String,
      techStack: _i7teguqh.Protocol().deserialize<List<String>>(
        jsonSerialization['techStack'],
      ),
      requiredSkills: _i7teguqh.Protocol().deserialize<List<String>>(
        jsonSerialization['requiredSkills'],
      ),
      stage: _ipte9d19.ProjectStage.fromJson(
        (jsonSerialization['stage'] as String),
      ),
      teamSize: jsonSerialization['teamSize'] as int?,
      weeklyCommitmentHours: jsonSerialization['weeklyCommitmentHours'] as int?,
      contributionTypes: _i7teguqh.Protocol().deserialize<List<String>>(
        jsonSerialization['contributionTypes'],
      ),
      repoUrl: jsonSerialization['repoUrl'] as String?,
      demoUrl: jsonSerialization['demoUrl'] as String?,
      coverStyle: jsonSerialization['coverStyle'] as int?,
      likeCount: jsonSerialization['likeCount'] as int?,
      commentCount: jsonSerialization['commentCount'] as int?,
      isSample: jsonSerialization['isSample'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isSample']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = ProjectTable();

  static const db = ProjectRepository._();

  @override
  int? id;

  int ownerId;

  String title;

  String tagline;

  String description;

  /// One of: AI/ML, Web, App, Cybersecurity, CP, Other.
  String category;

  List<String> techStack;

  List<String> requiredSkills;

  _ipte9d19.ProjectStage stage;

  int teamSize;

  int weeklyCommitmentHours;

  /// Kinds of contributions welcome, e.g. "UI development", "Testing".
  List<String> contributionTypes;

  String? repoUrl;

  String? demoUrl;

  /// Index into the app's cover palette, used for the feed card visuals.
  int coverStyle;

  int likeCount;

  int commentCount;

  bool isSample;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Project]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Project copyWith({
    int? id,
    int? ownerId,
    String? title,
    String? tagline,
    String? description,
    String? category,
    List<String>? techStack,
    List<String>? requiredSkills,
    _ipte9d19.ProjectStage? stage,
    int? teamSize,
    int? weeklyCommitmentHours,
    List<String>? contributionTypes,
    String? repoUrl,
    String? demoUrl,
    int? coverStyle,
    int? likeCount,
    int? commentCount,
    bool? isSample,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Project',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      'title': title,
      'tagline': tagline,
      'description': description,
      'category': category,
      'techStack': techStack.toJson(),
      'requiredSkills': requiredSkills.toJson(),
      'stage': stage.toJson(),
      'teamSize': teamSize,
      'weeklyCommitmentHours': weeklyCommitmentHours,
      'contributionTypes': contributionTypes.toJson(),
      if (repoUrl != null) 'repoUrl': repoUrl,
      if (demoUrl != null) 'demoUrl': demoUrl,
      'coverStyle': coverStyle,
      'likeCount': likeCount,
      'commentCount': commentCount,
      'isSample': isSample,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Project',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      'title': title,
      'tagline': tagline,
      'description': description,
      'category': category,
      'techStack': techStack.toJson(),
      'requiredSkills': requiredSkills.toJson(),
      'stage': stage.toJson(),
      'teamSize': teamSize,
      'weeklyCommitmentHours': weeklyCommitmentHours,
      'contributionTypes': contributionTypes.toJson(),
      if (repoUrl != null) 'repoUrl': repoUrl,
      if (demoUrl != null) 'demoUrl': demoUrl,
      'coverStyle': coverStyle,
      'likeCount': likeCount,
      'commentCount': commentCount,
      'isSample': isSample,
      'createdAt': createdAt.toJson(),
    };
  }

  static ProjectInclude include() {
    return ProjectInclude._();
  }

  static ProjectIncludeList includeList({
    _is.WhereExpressionBuilder<ProjectTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectTable>? orderBy,
    _is.OrderByListBuilder<ProjectTable>? orderByList,
    ProjectInclude? include,
  }) {
    return ProjectIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Project.t),
      orderByList: orderByList?.call(Project.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProjectImpl extends Project {
  _ProjectImpl({
    int? id,
    required int ownerId,
    required String title,
    required String tagline,
    required String description,
    required String category,
    required List<String> techStack,
    required List<String> requiredSkills,
    required _ipte9d19.ProjectStage stage,
    int? teamSize,
    int? weeklyCommitmentHours,
    required List<String> contributionTypes,
    String? repoUrl,
    String? demoUrl,
    int? coverStyle,
    int? likeCount,
    int? commentCount,
    bool? isSample,
    DateTime? createdAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         title: title,
         tagline: tagline,
         description: description,
         category: category,
         techStack: techStack,
         requiredSkills: requiredSkills,
         stage: stage,
         teamSize: teamSize,
         weeklyCommitmentHours: weeklyCommitmentHours,
         contributionTypes: contributionTypes,
         repoUrl: repoUrl,
         demoUrl: demoUrl,
         coverStyle: coverStyle,
         likeCount: likeCount,
         commentCount: commentCount,
         isSample: isSample,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Project]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Project copyWith({
    Object? id = _Undefined,
    int? ownerId,
    String? title,
    String? tagline,
    String? description,
    String? category,
    List<String>? techStack,
    List<String>? requiredSkills,
    _ipte9d19.ProjectStage? stage,
    int? teamSize,
    int? weeklyCommitmentHours,
    List<String>? contributionTypes,
    Object? repoUrl = _Undefined,
    Object? demoUrl = _Undefined,
    int? coverStyle,
    int? likeCount,
    int? commentCount,
    bool? isSample,
    DateTime? createdAt,
  }) {
    return Project(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      title: title ?? this.title,
      tagline: tagline ?? this.tagline,
      description: description ?? this.description,
      category: category ?? this.category,
      techStack: techStack ?? this.techStack.map((e0) => e0).toList(),
      requiredSkills:
          requiredSkills ?? this.requiredSkills.map((e0) => e0).toList(),
      stage: stage ?? this.stage,
      teamSize: teamSize ?? this.teamSize,
      weeklyCommitmentHours:
          weeklyCommitmentHours ?? this.weeklyCommitmentHours,
      contributionTypes:
          contributionTypes ?? this.contributionTypes.map((e0) => e0).toList(),
      repoUrl: repoUrl is String? ? repoUrl : this.repoUrl,
      demoUrl: demoUrl is String? ? demoUrl : this.demoUrl,
      coverStyle: coverStyle ?? this.coverStyle,
      likeCount: likeCount ?? this.likeCount,
      commentCount: commentCount ?? this.commentCount,
      isSample: isSample ?? this.isSample,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ProjectUpdateTable extends _is.UpdateTable<ProjectTable> {
  ProjectUpdateTable(super.table);

  _is.ColumnValue<int, int> ownerId(int value) => _is.ColumnValue(
    table.ownerId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> tagline(String value) => _is.ColumnValue(
    table.tagline,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> techStack(List<String> value) =>
      _is.ColumnValue(
        table.techStack,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> requiredSkills(
    List<String> value,
  ) => _is.ColumnValue(
    table.requiredSkills,
    value,
  );

  _is.ColumnValue<_ipte9d19.ProjectStage, _ipte9d19.ProjectStage> stage(
    _ipte9d19.ProjectStage value,
  ) => _is.ColumnValue(
    table.stage,
    value,
  );

  _is.ColumnValue<int, int> teamSize(int value) => _is.ColumnValue(
    table.teamSize,
    value,
  );

  _is.ColumnValue<int, int> weeklyCommitmentHours(int value) => _is.ColumnValue(
    table.weeklyCommitmentHours,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> contributionTypes(
    List<String> value,
  ) => _is.ColumnValue(
    table.contributionTypes,
    value,
  );

  _is.ColumnValue<String, String> repoUrl(String? value) => _is.ColumnValue(
    table.repoUrl,
    value,
  );

  _is.ColumnValue<String, String> demoUrl(String? value) => _is.ColumnValue(
    table.demoUrl,
    value,
  );

  _is.ColumnValue<int, int> coverStyle(int value) => _is.ColumnValue(
    table.coverStyle,
    value,
  );

  _is.ColumnValue<int, int> likeCount(int value) => _is.ColumnValue(
    table.likeCount,
    value,
  );

  _is.ColumnValue<int, int> commentCount(int value) => _is.ColumnValue(
    table.commentCount,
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

class ProjectTable extends _is.Table<int?> {
  ProjectTable({super.tableRelation}) : super(tableName: 'project') {
    updateTable = ProjectUpdateTable(this);
    ownerId = _is.ColumnInt(
      'ownerId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    tagline = _is.ColumnString(
      'tagline',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    techStack = _is.ColumnSerializable<List<String>>(
      'techStack',
      this,
    );
    requiredSkills = _is.ColumnSerializable<List<String>>(
      'requiredSkills',
      this,
    );
    stage = _is.ColumnEnum(
      'stage',
      this,
      _is.EnumSerialization.byName,
    );
    teamSize = _is.ColumnInt(
      'teamSize',
      this,
      hasDefault: true,
    );
    weeklyCommitmentHours = _is.ColumnInt(
      'weeklyCommitmentHours',
      this,
      hasDefault: true,
    );
    contributionTypes = _is.ColumnSerializable<List<String>>(
      'contributionTypes',
      this,
    );
    repoUrl = _is.ColumnString(
      'repoUrl',
      this,
    );
    demoUrl = _is.ColumnString(
      'demoUrl',
      this,
    );
    coverStyle = _is.ColumnInt(
      'coverStyle',
      this,
      hasDefault: true,
    );
    likeCount = _is.ColumnInt(
      'likeCount',
      this,
      hasDefault: true,
    );
    commentCount = _is.ColumnInt(
      'commentCount',
      this,
      hasDefault: true,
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

  late final ProjectUpdateTable updateTable;

  late final _is.ColumnInt ownerId;

  late final _is.ColumnString title;

  late final _is.ColumnString tagline;

  late final _is.ColumnString description;

  /// One of: AI/ML, Web, App, Cybersecurity, CP, Other.
  late final _is.ColumnString category;

  late final _is.ColumnSerializable<List<String>> techStack;

  late final _is.ColumnSerializable<List<String>> requiredSkills;

  late final _is.ColumnEnum<_ipte9d19.ProjectStage> stage;

  late final _is.ColumnInt teamSize;

  late final _is.ColumnInt weeklyCommitmentHours;

  /// Kinds of contributions welcome, e.g. "UI development", "Testing".
  late final _is.ColumnSerializable<List<String>> contributionTypes;

  late final _is.ColumnString repoUrl;

  late final _is.ColumnString demoUrl;

  /// Index into the app's cover palette, used for the feed card visuals.
  late final _is.ColumnInt coverStyle;

  late final _is.ColumnInt likeCount;

  late final _is.ColumnInt commentCount;

  late final _is.ColumnBool isSample;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    ownerId,
    title,
    tagline,
    description,
    category,
    techStack,
    requiredSkills,
    stage,
    teamSize,
    weeklyCommitmentHours,
    contributionTypes,
    repoUrl,
    demoUrl,
    coverStyle,
    likeCount,
    commentCount,
    isSample,
    createdAt,
  ];
}

class ProjectInclude extends _is.IncludeObject {
  ProjectInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Project.t;
}

class ProjectIncludeList extends _is.IncludeList {
  ProjectIncludeList._({
    _is.WhereExpressionBuilder<ProjectTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Project.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Project.t;
}

class ProjectRepository {
  const ProjectRepository._();

  /// Returns a list of [Project]s matching the given query parameters.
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
  Future<List<Project>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectTable>? orderBy,
    _is.OrderByListBuilder<ProjectTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Project>(
      where: where?.call(Project.t),
      orderBy: orderBy?.call(Project.t),
      orderByList: orderByList?.call(Project.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Project] matching the given query parameters.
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
  Future<Project?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectTable>? where,
    int? offset,
    _is.OrderByBuilder<ProjectTable>? orderBy,
    _is.OrderByListBuilder<ProjectTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Project>(
      where: where?.call(Project.t),
      orderBy: orderBy?.call(Project.t),
      orderByList: orderByList?.call(Project.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Project] by its [id] or null if no such row exists.
  Future<Project?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Project>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Project]s in the list and returns the inserted rows.
  ///
  /// The returned [Project]s will have their `id` fields set.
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
  Future<List<Project>> insert(
    _is.DatabaseSession session,
    List<Project> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Project>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Project] and returns the inserted row.
  ///
  /// The returned [Project] will have its `id` field set.
  Future<Project> insertRow(
    _is.DatabaseSession session,
    Project row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Project>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Project]s in the list and returns the resulting rows.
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
  /// The returned [Project]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Project>> upsert(
    _is.DatabaseSession session,
    List<Project> rows, {
    required _is.ColumnSelections<ProjectTable> conflictColumns,
    _is.ColumnSelections<ProjectTable>? updateColumns,
    _is.WhereExpressionBuilder<ProjectTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Project>(
      rows,
      conflictColumns: conflictColumns(Project.t),
      updateColumns: updateColumns?.call(Project.t),
      updateWhere: updateWhere?.call(Project.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Project] and returns the resulting row.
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
  /// The returned [Project] will have its `id` field set.
  Future<Project?> upsertRow(
    _is.DatabaseSession session,
    Project row, {
    required _is.ColumnSelections<ProjectTable> conflictColumns,
    _is.ColumnSelections<ProjectTable>? updateColumns,
    _is.WhereExpressionBuilder<ProjectTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Project>(
      row,
      conflictColumns: conflictColumns(Project.t),
      updateColumns: updateColumns?.call(Project.t),
      updateWhere: updateWhere?.call(Project.t),
      transaction: transaction,
    );
  }

  /// Updates all [Project]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Project>> update(
    _is.DatabaseSession session,
    List<Project> rows, {
    _is.ColumnSelections<ProjectTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Project>(
      rows,
      columns: columns?.call(Project.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Project]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Project> updateRow(
    _is.DatabaseSession session,
    Project row, {
    _is.ColumnSelections<ProjectTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Project>(
      row,
      columns: columns?.call(Project.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Project] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Project?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ProjectUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Project>(
      id,
      columnValues: columnValues(Project.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Project]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Project>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ProjectUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ProjectTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectTable>? orderBy,
    _is.OrderByListBuilder<ProjectTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Project>(
      columnValues: columnValues(Project.t.updateTable),
      where: where(Project.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Project.t),
      orderByList: orderByList?.call(Project.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Project]s in the list and returns the deleted rows.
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
  Future<List<Project>> delete(
    _is.DatabaseSession session,
    List<Project> rows, {
    _is.OrderByBuilder<ProjectTable>? orderBy,
    _is.OrderByListBuilder<ProjectTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Project>(
      rows,
      orderBy: orderBy?.call(Project.t),
      orderByList: orderByList?.call(Project.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Project].
  Future<Project> deleteRow(
    _is.DatabaseSession session,
    Project row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Project>(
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
  Future<List<Project>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProjectTable> where,
    _is.OrderByBuilder<ProjectTable>? orderBy,
    _is.OrderByListBuilder<ProjectTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Project>(
      where: where(Project.t),
      orderBy: orderBy?.call(Project.t),
      orderByList: orderByList?.call(Project.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Project>(
      where: where?.call(Project.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Project] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProjectTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Project>(
      where: where(Project.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
