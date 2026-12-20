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
import 'package:campussphere_client/src/protocol/protocol.dart' as _i032x98e;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// A student's CampusSphere profile. Sample profiles (seed data for the demo)
/// have no auth user and are marked with [isSample].
abstract class StudentProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser,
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
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['authUserId'],
            ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i032x98e.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      fullName: jsonSerialization['fullName'] as String,
      college: jsonSerialization['college'] as String,
      department: jsonSerialization['department'] as String,
      year: jsonSerialization['year'] as int,
      bio: jsonSerialization['bio'] as String?,
      skills: _i032x98e.Protocol().deserialize<List<String>>(
        jsonSerialization['skills'],
      ),
      interests: _i032x98e.Protocol().deserialize<List<String>>(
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
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['linksConsent']),
      isSample: jsonSerialization['isSample'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isSample']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue? authUserId;

  /// The signed-in account this profile belongs to. Null for sample profiles.
  _iacc.AuthUser? authUser;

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

  /// Returns a shallow copy of this [StudentProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StudentProfile copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser,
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StudentProfileImpl extends StudentProfile {
  _StudentProfileImpl({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser,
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
  @_isc.useResult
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
      authUserId: authUserId is _isc.UuidValue? ? authUserId : this.authUserId,
      authUser: authUser is _iacc.AuthUser?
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
