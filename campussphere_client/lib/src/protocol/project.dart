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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'project_stage.dart' as _ipte9d19;

/// A student project, including its Project DNA (stack, stage, skills,
/// commitment) used for matching.
abstract class Project
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      techStack: _i032x98e.Protocol().deserialize<List<String>>(
        jsonSerialization['techStack'],
      ),
      requiredSkills: _i032x98e.Protocol().deserialize<List<String>>(
        jsonSerialization['requiredSkills'],
      ),
      stage: _ipte9d19.ProjectStage.fromJson(
        (jsonSerialization['stage'] as String),
      ),
      teamSize: jsonSerialization['teamSize'] as int?,
      weeklyCommitmentHours: jsonSerialization['weeklyCommitmentHours'] as int?,
      contributionTypes: _i032x98e.Protocol().deserialize<List<String>>(
        jsonSerialization['contributionTypes'],
      ),
      repoUrl: jsonSerialization['repoUrl'] as String?,
      demoUrl: jsonSerialization['demoUrl'] as String?,
      coverStyle: jsonSerialization['coverStyle'] as int?,
      likeCount: jsonSerialization['likeCount'] as int?,
      commentCount: jsonSerialization['commentCount'] as int?,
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

  /// Returns a shallow copy of this [Project]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
