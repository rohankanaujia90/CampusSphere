/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:campussphere_server/src/generated/protocol.dart' as _i7teguqh;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;

/// A student's CampusSphere profile. Sample profiles (seed data for the demo)
/// have no auth user and are marked with [isSample].
abstract class StudentProfile
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  StudentProfile._({
    this.id,
    this.authUserId,
    this.authUser,
    required this.fullName,
    required this.college,
    required this.department,
    required this.year,
    String? bio,
    required this.skills,
    required this.interests,
    this.careerGoal,
    int? weeklyHours,
    this.githubUrl,
    this.leetcodeUrl,
    this.codechefUrl,
    this.linkedinUrl,
    bool? linksConsent,
    bool? isSample,
    DateTime? createdAt,
  }) : bio = bio ?? '',
       weeklyHours = weeklyHours ?? 6,
       linksConsent = linksConsent ?? false,
       isSample = isSample ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory StudentProfile({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser,
    required String fullName,
    required String college,
    required String department,
    required int year,
    String? bio,
    required List<String> skills,
    required List<String> interests,
    String? careerGoal,
    int? weeklyHours,
    String? githubUrl,
    String? leetcodeUrl,
    String? codechefUrl,
    String? linkedinUrl,
    bool? linksConsent,
    bool? isSample,
    DateTime? createdAt,
  }) = _StudentProfileImpl;

  factory StudentProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return StudentProfile(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['authUserId'],
            ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i7teguqh.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['authUser'],
            ),
      fullName: jsonSerialization['fullName'] as String,
      college: jsonSerialization['college'] as String,
      department: jsonSerialization['department'] as String,
      year: jsonSerialization['year'] as int,
      bio: jsonSerialization['bio'] as String?,
      skills: _i7teguqh.Protocol().deserialize<List<String>>(
        jsonSerialization['skills'],
      ),
      interests: _i7teguqh.Protocol().deserialize<List<String>>(
        jsonSerialization['interests'],
      ),
      careerGoal: jsonSerialization['careerGoal'] as String?,
      weeklyHours: jsonSerialization['weeklyHours'] as int?,
      githubUrl: jsonSerialization['githubUrl'] as String?,
      leetcodeUrl: jsonSerialization['leetcodeUrl'] as String?,
      codechefUrl: jsonSerialization['codechefUrl'] as String?,
      linkedinUrl: jsonSerialization['linkedinUrl'] as String?,
      linksConsent: jsonSerialization['linksConsent'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['linksConsent']),
      isSample: jsonSerialization['isSample'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isSample']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = StudentProfileTable();

  static const db = StudentProfileRepository._();

  @override
  int? id;

  _is.UuidValue? authUserId;

  /// The signed-in account this profile belongs to. Null for sample profiles.
  _iacs.AuthUser? authUser;

  String fullName;

  String college;

  String department;

  /// Academic year, 1-5.
  int year;

  String bio;

  /// Self-reported skills, e.g. "Flutter", "Python".
  List<String> skills;

  List<String> interests;

  /// Key of a career track from the CareerCompass catalog, e.g. "sde".
  String? careerGoal;

  /// Hours per week the student can spend on projects and learning.
  int weeklyHours;

  String? githubUrl;

  String? leetcodeUrl;

  String? codechefUrl;

  String? linkedinUrl;

  /// True when the student agreed that the links above may be shown and used
  /// as (unverified) signals in their assessment.
  bool linksConsent;

  bool isSample;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [StudentProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  StudentProfile copyWith({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser,
    String? fullName,
    String? college,
    String? department,
    int? year,
    String? bio,
    List<String>? skills,
    List<String>? interests,
    String? careerGoal,
    int? weeklyHours,
    String? githubUrl,
    String? leetcodeUrl,
    String? codechefUrl,
    String? linkedinUrl,
    bool? linksConsent,
    bool? isSample,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudentProfile',
      if (id != null) 'id': id,
      if (authUserId != null) 'authUserId': authUserId?.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'fullName': fullName,
      'college': college,
      'department': department,
      'year': year,
      'bio': bio,
      'skills': skills.toJson(),
      'interests': interests.toJson(),
      if (careerGoal != null) 'careerGoal': careerGoal,
      'weeklyHours': weeklyHours,
      if (githubUrl != null) 'githubUrl': githubUrl,
      if (leetcodeUrl != null) 'leetcodeUrl': leetcodeUrl,
      if (codechefUrl != null) 'codechefUrl': codechefUrl,
      if (linkedinUrl != null) 'linkedinUrl': linkedinUrl,
      'linksConsent': linksConsent,
      'isSample': isSample,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StudentProfile',
      if (id != null) 'id': id,
      if (authUserId != null) 'authUserId': authUserId?.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'fullName': fullName,
      'college': college,
      'department': department,
      'year': year,
      'bio': bio,
      'skills': skills.toJson(),
      'interests': interests.toJson(),
      if (careerGoal != null) 'careerGoal': careerGoal,
      'weeklyHours': weeklyHours,
      if (githubUrl != null) 'githubUrl': githubUrl,
      if (leetcodeUrl != null) 'leetcodeUrl': leetcodeUrl,
      if (codechefUrl != null) 'codechefUrl': codechefUrl,
      if (linkedinUrl != null) 'linkedinUrl': linkedinUrl,
      'linksConsent': linksConsent,
      'isSample': isSample,
      'createdAt': createdAt.toJson(),
    };
  }

  static StudentProfileInclude include({_iacs.AuthUserInclude? authUser}) {
    return StudentProfileInclude._(authUser: authUser);
  }

  static StudentProfileIncludeList includeList({
    _is.WhereExpressionBuilder<StudentProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudentProfileTable>? orderBy,
    _is.OrderByListBuilder<StudentProfileTable>? orderByList,
    StudentProfileInclude? include,
  }) {
    return StudentProfileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StudentProfile.t),
      orderByList: orderByList?.call(StudentProfile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StudentProfileImpl extends StudentProfile {
  _StudentProfileImpl({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser,
    required String fullName,
    required String college,
    required String department,
    required int year,
    String? bio,
    required List<String> skills,
    required List<String> interests,
    String? careerGoal,
    int? weeklyHours,
    String? githubUrl,
    String? leetcodeUrl,
    String? codechefUrl,
    String? linkedinUrl,
    bool? linksConsent,
    bool? isSample,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         fullName: fullName,
         college: college,
         department: department,
         year: year,
         bio: bio,
         skills: skills,
         interests: interests,
         careerGoal: careerGoal,
         weeklyHours: weeklyHours,
         githubUrl: githubUrl,
         leetcodeUrl: leetcodeUrl,
         codechefUrl: codechefUrl,
         linkedinUrl: linkedinUrl,
         linksConsent: linksConsent,
         isSample: isSample,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [StudentProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  StudentProfile copyWith({
    Object? id = _Undefined,
    Object? authUserId = _Undefined,
    Object? authUser = _Undefined,
    String? fullName,
    String? college,
    String? department,
    int? year,
    String? bio,
    List<String>? skills,
    List<String>? interests,
    Object? careerGoal = _Undefined,
    int? weeklyHours,
    Object? githubUrl = _Undefined,
    Object? leetcodeUrl = _Undefined,
    Object? codechefUrl = _Undefined,
    Object? linkedinUrl = _Undefined,
    bool? linksConsent,
    bool? isSample,
    DateTime? createdAt,
  }) {
    return StudentProfile(
      id: id is int? ? id : this.id,
      authUserId: authUserId is _is.UuidValue? ? authUserId : this.authUserId,
      authUser: authUser is _iacs.AuthUser?
          ? authUser
          : this.authUser?.copyWith(),
      fullName: fullName ?? this.fullName,
      college: college ?? this.college,
      department: department ?? this.department,
      year: year ?? this.year,
      bio: bio ?? this.bio,
      skills: skills ?? this.skills.map((e0) => e0).toList(),
      interests: interests ?? this.interests.map((e0) => e0).toList(),
      careerGoal: careerGoal is String? ? careerGoal : this.careerGoal,
      weeklyHours: weeklyHours ?? this.weeklyHours,
      githubUrl: githubUrl is String? ? githubUrl : this.githubUrl,
      leetcodeUrl: leetcodeUrl is String? ? leetcodeUrl : this.leetcodeUrl,
      codechefUrl: codechefUrl is String? ? codechefUrl : this.codechefUrl,
      linkedinUrl: linkedinUrl is String? ? linkedinUrl : this.linkedinUrl,
      linksConsent: linksConsent ?? this.linksConsent,
      isSample: isSample ?? this.isSample,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class StudentProfileUpdateTable extends _is.UpdateTable<StudentProfileTable> {
  StudentProfileUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> fullName(String value) => _is.ColumnValue(
    table.fullName,
    value,
  );

  _is.ColumnValue<String, String> college(String value) => _is.ColumnValue(
    table.college,
    value,
  );

  _is.ColumnValue<String, String> department(String value) => _is.ColumnValue(
    table.department,
    value,
  );

  _is.ColumnValue<int, int> year(int value) => _is.ColumnValue(
    table.year,
    value,
  );

  _is.ColumnValue<String, String> bio(String value) => _is.ColumnValue(
    table.bio,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> skills(List<String> value) =>
      _is.ColumnValue(
        table.skills,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> interests(List<String> value) =>
      _is.ColumnValue(
        table.interests,
        value,
      );

  _is.ColumnValue<String, String> careerGoal(String? value) => _is.ColumnValue(
    table.careerGoal,
    value,
  );

  _is.ColumnValue<int, int> weeklyHours(int value) => _is.ColumnValue(
    table.weeklyHours,
    value,
  );

  _is.ColumnValue<String, String> githubUrl(String? value) => _is.ColumnValue(
    table.githubUrl,
    value,
  );

  _is.ColumnValue<String, String> leetcodeUrl(String? value) => _is.ColumnValue(
    table.leetcodeUrl,
    value,
  );

  _is.ColumnValue<String, String> codechefUrl(String? value) => _is.ColumnValue(
    table.codechefUrl,
    value,
  );

  _is.ColumnValue<String, String> linkedinUrl(String? value) => _is.ColumnValue(
    table.linkedinUrl,
    value,
  );

  _is.ColumnValue<bool, bool> linksConsent(bool value) => _is.ColumnValue(
    table.linksConsent,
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

class StudentProfileTable extends _is.Table<int?> {
  StudentProfileTable({super.tableRelation})
    : super(tableName: 'student_profile') {
    updateTable = StudentProfileUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    fullName = _is.ColumnString(
      'fullName',
      this,
    );
    college = _is.ColumnString(
      'college',
      this,
    );
    department = _is.ColumnString(
      'department',
      this,
    );
    year = _is.ColumnInt(
      'year',
      this,
    );
    bio = _is.ColumnString(
      'bio',
      this,
      hasDefault: true,
    );
    skills = _is.ColumnSerializable<List<String>>(
      'skills',
      this,
    );
    interests = _is.ColumnSerializable<List<String>>(
      'interests',
      this,
    );
    careerGoal = _is.ColumnString(
      'careerGoal',
      this,
    );
    weeklyHours = _is.ColumnInt(
      'weeklyHours',
      this,
      hasDefault: true,
    );
    githubUrl = _is.ColumnString(
      'githubUrl',
      this,
    );
    leetcodeUrl = _is.ColumnString(
      'leetcodeUrl',
      this,
    );
    codechefUrl = _is.ColumnString(
      'codechefUrl',
      this,
    );
    linkedinUrl = _is.ColumnString(
      'linkedinUrl',
      this,
    );
    linksConsent = _is.ColumnBool(
      'linksConsent',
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

  late final StudentProfileUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  /// The signed-in account this profile belongs to. Null for sample profiles.
  _iacs.AuthUserTable? _authUser;

  late final _is.ColumnString fullName;

  late final _is.ColumnString college;

  late final _is.ColumnString department;

  /// Academic year, 1-5.
  late final _is.ColumnInt year;

  late final _is.ColumnString bio;

  /// Self-reported skills, e.g. "Flutter", "Python".
  late final _is.ColumnSerializable<List<String>> skills;

  late final _is.ColumnSerializable<List<String>> interests;

  /// Key of a career track from the CareerCompass catalog, e.g. "sde".
  late final _is.ColumnString careerGoal;

  /// Hours per week the student can spend on projects and learning.
  late final _is.ColumnInt weeklyHours;

  late final _is.ColumnString githubUrl;

  late final _is.ColumnString leetcodeUrl;

  late final _is.ColumnString codechefUrl;

  late final _is.ColumnString linkedinUrl;

  /// True when the student agreed that the links above may be shown and used
  /// as (unverified) signals in their assessment.
  late final _is.ColumnBool linksConsent;

  late final _is.ColumnBool isSample;

  late final _is.ColumnDateTime createdAt;

  _iacs.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _is.createRelationTable(
      relationFieldName: 'authUser',
      field: StudentProfile.t.authUserId,
      foreignField: _iacs.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iacs.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _authUser!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    fullName,
    college,
    department,
    year,
    bio,
    skills,
    interests,
    careerGoal,
    weeklyHours,
    githubUrl,
    leetcodeUrl,
    codechefUrl,
    linkedinUrl,
    linksConsent,
    isSample,
    createdAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'authUser') {
      return authUser;
    }
    return null;
  }
}

class StudentProfileInclude extends _is.IncludeObject {
  StudentProfileInclude._({_iacs.AuthUserInclude? authUser}) {
    _authUser = authUser;
  }

  _iacs.AuthUserInclude? _authUser;

  @override
  Map<String, _is.Include?> get includes => {'authUser': _authUser};

  @override
  _is.Table<int?> get table => StudentProfile.t;
}

class StudentProfileIncludeList extends _is.IncludeList {
  StudentProfileIncludeList._({
    _is.WhereExpressionBuilder<StudentProfileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(StudentProfile.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => StudentProfile.t;
}

class StudentProfileRepository {
  const StudentProfileRepository._();

  final attachRow = const StudentProfileAttachRowRepository._();

  final detachRow = const StudentProfileDetachRowRepository._();

  /// Returns a list of [StudentProfile]s matching the given query parameters.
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
  Future<List<StudentProfile>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudentProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudentProfileTable>? orderBy,
    _is.OrderByListBuilder<StudentProfileTable>? orderByList,
    _is.Transaction? transaction,
    StudentProfileInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<StudentProfile>(
      where: where?.call(StudentProfile.t),
      orderBy: orderBy?.call(StudentProfile.t),
      orderByList: orderByList?.call(StudentProfile.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [StudentProfile] matching the given query parameters.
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
  Future<StudentProfile?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudentProfileTable>? where,
    int? offset,
    _is.OrderByBuilder<StudentProfileTable>? orderBy,
    _is.OrderByListBuilder<StudentProfileTable>? orderByList,
    _is.Transaction? transaction,
    StudentProfileInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<StudentProfile>(
      where: where?.call(StudentProfile.t),
      orderBy: orderBy?.call(StudentProfile.t),
      orderByList: orderByList?.call(StudentProfile.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [StudentProfile] by its [id] or null if no such row exists.
  Future<StudentProfile?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    StudentProfileInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<StudentProfile>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [StudentProfile]s in the list and returns the inserted rows.
  ///
  /// The returned [StudentProfile]s will have their `id` fields set.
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
  Future<List<StudentProfile>> insert(
    _is.DatabaseSession session,
    List<StudentProfile> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<StudentProfile>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [StudentProfile] and returns the inserted row.
  ///
  /// The returned [StudentProfile] will have its `id` field set.
  Future<StudentProfile> insertRow(
    _is.DatabaseSession session,
    StudentProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<StudentProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [StudentProfile]s in the list and returns the resulting rows.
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
  /// The returned [StudentProfile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudentProfile>> upsert(
    _is.DatabaseSession session,
    List<StudentProfile> rows, {
    required _is.ColumnSelections<StudentProfileTable> conflictColumns,
    _is.ColumnSelections<StudentProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<StudentProfileTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<StudentProfile>(
      rows,
      conflictColumns: conflictColumns(StudentProfile.t),
      updateColumns: updateColumns?.call(StudentProfile.t),
      updateWhere: updateWhere?.call(StudentProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [StudentProfile] and returns the resulting row.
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
  /// The returned [StudentProfile] will have its `id` field set.
  Future<StudentProfile?> upsertRow(
    _is.DatabaseSession session,
    StudentProfile row, {
    required _is.ColumnSelections<StudentProfileTable> conflictColumns,
    _is.ColumnSelections<StudentProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<StudentProfileTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<StudentProfile>(
      row,
      conflictColumns: conflictColumns(StudentProfile.t),
      updateColumns: updateColumns?.call(StudentProfile.t),
      updateWhere: updateWhere?.call(StudentProfile.t),
      transaction: transaction,
    );
  }

  /// Updates all [StudentProfile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudentProfile>> update(
    _is.DatabaseSession session,
    List<StudentProfile> rows, {
    _is.ColumnSelections<StudentProfileTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<StudentProfile>(
      rows,
      columns: columns?.call(StudentProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [StudentProfile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<StudentProfile> updateRow(
    _is.DatabaseSession session,
    StudentProfile row, {
    _is.ColumnSelections<StudentProfileTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<StudentProfile>(
      row,
      columns: columns?.call(StudentProfile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StudentProfile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<StudentProfile?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<StudentProfileUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<StudentProfile>(
      id,
      columnValues: columnValues(StudentProfile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [StudentProfile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudentProfile>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<StudentProfileUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<StudentProfileTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudentProfileTable>? orderBy,
    _is.OrderByListBuilder<StudentProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<StudentProfile>(
      columnValues: columnValues(StudentProfile.t.updateTable),
      where: where(StudentProfile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StudentProfile.t),
      orderByList: orderByList?.call(StudentProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [StudentProfile]s in the list and returns the deleted rows.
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
  Future<List<StudentProfile>> delete(
    _is.DatabaseSession session,
    List<StudentProfile> rows, {
    _is.OrderByBuilder<StudentProfileTable>? orderBy,
    _is.OrderByListBuilder<StudentProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<StudentProfile>(
      rows,
      orderBy: orderBy?.call(StudentProfile.t),
      orderByList: orderByList?.call(StudentProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [StudentProfile].
  Future<StudentProfile> deleteRow(
    _is.DatabaseSession session,
    StudentProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<StudentProfile>(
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
  Future<List<StudentProfile>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StudentProfileTable> where,
    _is.OrderByBuilder<StudentProfileTable>? orderBy,
    _is.OrderByListBuilder<StudentProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<StudentProfile>(
      where: where(StudentProfile.t),
      orderBy: orderBy?.call(StudentProfile.t),
      orderByList: orderByList?.call(StudentProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudentProfileTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<StudentProfile>(
      where: where?.call(StudentProfile.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [StudentProfile] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StudentProfileTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<StudentProfile>(
      where: where(StudentProfile.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class StudentProfileAttachRowRepository {
  const StudentProfileAttachRowRepository._();

  /// Creates a relation between the given [StudentProfile] and [AuthUser]
  /// by setting the [StudentProfile]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _is.DatabaseSession session,
    StudentProfile studentProfile,
    _iacs.AuthUser authUser, {
    _is.Transaction? transaction,
  }) async {
    if (studentProfile.id == null) {
      throw ArgumentError.notNull('studentProfile.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $studentProfile = studentProfile.copyWith(authUserId: authUser.id);
    await session.db.updateRow<StudentProfile>(
      $studentProfile,
      columns: [StudentProfile.t.authUserId],
      transaction: transaction,
    );
  }
}

class StudentProfileDetachRowRepository {
  const StudentProfileDetachRowRepository._();

  /// Detaches the relation between this [StudentProfile] and the [AuthUser] set in `authUser`
  /// by setting the [StudentProfile]'s foreign key `authUserId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> authUser(
    _is.DatabaseSession session,
    StudentProfile studentProfile, {
    _is.Transaction? transaction,
  }) async {
    if (studentProfile.id == null) {
      throw ArgumentError.notNull('studentProfile.id');
    }

    var $studentProfile = studentProfile.copyWith(authUserId: null);
    await session.db.updateRow<StudentProfile>(
      $studentProfile,
      columns: [StudentProfile.t.authUserId],
      transaction: transaction,
    );
  }
}
