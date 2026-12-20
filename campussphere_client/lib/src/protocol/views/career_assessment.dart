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
import '../roadmap_task.dart' as _i5507dx8;
import '../views/category_assessment.dart' as _i147b384;
import '../views/feed_item.dart' as _i99pgbcs;

abstract class CareerAssessment
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CareerAssessment._({
    required this.trackKey,
    required this.trackTitle,
    required this.overallProgress,
    required this.categories,
    required this.verifiedCount,
    required this.selfReportedCount,
    required this.inferredCount,
    required this.gapSkills,
    this.nextTask,
    required this.practiceProjects,
    required this.disclaimer,
  });

  factory CareerAssessment({
    required String trackKey,
    required String trackTitle,
    required int overallProgress,
    required List<_i147b384.CategoryAssessment> categories,
    required int verifiedCount,
    required int selfReportedCount,
    required int inferredCount,
    required List<String> gapSkills,
    _i5507dx8.RoadmapTask? nextTask,
    required List<_i99pgbcs.FeedItem> practiceProjects,
    required String disclaimer,
  }) = _CareerAssessmentImpl;

  factory CareerAssessment.fromJson(Map<String, dynamic> jsonSerialization) {
    return CareerAssessment(
      trackKey: jsonSerialization['trackKey'] as String,
      trackTitle: jsonSerialization['trackTitle'] as String,
      overallProgress: jsonSerialization['overallProgress'] as int,
      categories: _i032x98e.Protocol()
          .deserialize<List<_i147b384.CategoryAssessment>>(
            jsonSerialization['categories'],
          ),
      verifiedCount: jsonSerialization['verifiedCount'] as int,
      selfReportedCount: jsonSerialization['selfReportedCount'] as int,
      inferredCount: jsonSerialization['inferredCount'] as int,
      gapSkills: _i032x98e.Protocol().deserialize<List<String>>(
        jsonSerialization['gapSkills'],
      ),
      nextTask: jsonSerialization['nextTask'] == null
          ? null
          : _i032x98e.Protocol().deserialize<_i5507dx8.RoadmapTask>(
              jsonSerialization['nextTask'],
            ),
      practiceProjects: _i032x98e.Protocol()
          .deserialize<List<_i99pgbcs.FeedItem>>(
            jsonSerialization['practiceProjects'],
          ),
      disclaimer: jsonSerialization['disclaimer'] as String,
    );
  }

  String trackKey;

  String trackTitle;

  /// 0-100 progress against the track rubric. Not a hiring probability.
  int overallProgress;

  List<_i147b384.CategoryAssessment> categories;

  int verifiedCount;

  int selfReportedCount;

  int inferredCount;

  List<String> gapSkills;

  _i5507dx8.RoadmapTask? nextTask;

  /// Projects with open roles that exercise the student's gap skills.
  List<_i99pgbcs.FeedItem> practiceProjects;

  String disclaimer;

  /// Returns a shallow copy of this [CareerAssessment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CareerAssessment copyWith({
    String? trackKey,
    String? trackTitle,
    int? overallProgress,
    List<_i147b384.CategoryAssessment>? categories,
    int? verifiedCount,
    int? selfReportedCount,
    int? inferredCount,
    List<String>? gapSkills,
    _i5507dx8.RoadmapTask? nextTask,
    List<_i99pgbcs.FeedItem>? practiceProjects,
    String? disclaimer,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CareerAssessment',
      'trackKey': trackKey,
      'trackTitle': trackTitle,
      'overallProgress': overallProgress,
      'categories': categories.toJson(valueToJson: (v) => v.toJson()),
      'verifiedCount': verifiedCount,
      'selfReportedCount': selfReportedCount,
      'inferredCount': inferredCount,
      'gapSkills': gapSkills.toJson(),
      if (nextTask != null) 'nextTask': nextTask?.toJson(),
      'practiceProjects': practiceProjects.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'disclaimer': disclaimer,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CareerAssessment',
      'trackKey': trackKey,
      'trackTitle': trackTitle,
      'overallProgress': overallProgress,
      'categories': categories.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'verifiedCount': verifiedCount,
      'selfReportedCount': selfReportedCount,
      'inferredCount': inferredCount,
      'gapSkills': gapSkills.toJson(),
      if (nextTask != null) 'nextTask': nextTask?.toJsonForProtocol(),
      'practiceProjects': practiceProjects.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'disclaimer': disclaimer,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CareerAssessmentImpl extends CareerAssessment {
  _CareerAssessmentImpl({
    required String trackKey,
    required String trackTitle,
    required int overallProgress,
    required List<_i147b384.CategoryAssessment> categories,
    required int verifiedCount,
    required int selfReportedCount,
    required int inferredCount,
    required List<String> gapSkills,
    _i5507dx8.RoadmapTask? nextTask,
    required List<_i99pgbcs.FeedItem> practiceProjects,
    required String disclaimer,
  }) : super._(
         trackKey: trackKey,
         trackTitle: trackTitle,
         overallProgress: overallProgress,
         categories: categories,
         verifiedCount: verifiedCount,
         selfReportedCount: selfReportedCount,
         inferredCount: inferredCount,
         gapSkills: gapSkills,
         nextTask: nextTask,
         practiceProjects: practiceProjects,
         disclaimer: disclaimer,
       );

  /// Returns a shallow copy of this [CareerAssessment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CareerAssessment copyWith({
    String? trackKey,
    String? trackTitle,
    int? overallProgress,
    List<_i147b384.CategoryAssessment>? categories,
    int? verifiedCount,
    int? selfReportedCount,
    int? inferredCount,
    List<String>? gapSkills,
    Object? nextTask = _Undefined,
    List<_i99pgbcs.FeedItem>? practiceProjects,
    String? disclaimer,
  }) {
    return CareerAssessment(
      trackKey: trackKey ?? this.trackKey,
      trackTitle: trackTitle ?? this.trackTitle,
      overallProgress: overallProgress ?? this.overallProgress,
      categories:
          categories ?? this.categories.map((e0) => e0.copyWith()).toList(),
      verifiedCount: verifiedCount ?? this.verifiedCount,
      selfReportedCount: selfReportedCount ?? this.selfReportedCount,
      inferredCount: inferredCount ?? this.inferredCount,
      gapSkills: gapSkills ?? this.gapSkills.map((e0) => e0).toList(),
      nextTask: nextTask is _i5507dx8.RoadmapTask?
          ? nextTask
          : this.nextTask?.copyWith(),
      practiceProjects:
          practiceProjects ??
          this.practiceProjects.map((e0) => e0.copyWith()).toList(),
      disclaimer: disclaimer ?? this.disclaimer,
    );
  }
}
