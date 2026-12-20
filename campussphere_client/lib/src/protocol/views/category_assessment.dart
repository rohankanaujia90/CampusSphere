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
import '../views/criterion_view.dart' as _i5fj8w1f;

abstract class CategoryAssessment
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CategoryAssessment._({
    required this.key,
    required this.title,
    required this.progress,
    required this.criteria,
  });

  factory CategoryAssessment({
    required String key,
    required String title,
    required int progress,
    required List<_i5fj8w1f.CriterionView> criteria,
  }) = _CategoryAssessmentImpl;

  factory CategoryAssessment.fromJson(Map<String, dynamic> jsonSerialization) {
    return CategoryAssessment(
      key: jsonSerialization['key'] as String,
      title: jsonSerialization['title'] as String,
      progress: jsonSerialization['progress'] as int,
      criteria: _i032x98e.Protocol().deserialize<List<_i5fj8w1f.CriterionView>>(
        jsonSerialization['criteria'],
      ),
    );
  }

  String key;

  String title;

  /// 0-100: weighted share of this category's criteria that are met.
  int progress;

  List<_i5fj8w1f.CriterionView> criteria;

  /// Returns a shallow copy of this [CategoryAssessment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CategoryAssessment copyWith({
    String? key,
    String? title,
    int? progress,
    List<_i5fj8w1f.CriterionView>? criteria,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CategoryAssessment',
      'key': key,
      'title': title,
      'progress': progress,
      'criteria': criteria.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CategoryAssessment',
      'key': key,
      'title': title,
      'progress': progress,
      'criteria': criteria.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CategoryAssessmentImpl extends CategoryAssessment {
  _CategoryAssessmentImpl({
    required String key,
    required String title,
    required int progress,
    required List<_i5fj8w1f.CriterionView> criteria,
  }) : super._(
         key: key,
         title: title,
         progress: progress,
         criteria: criteria,
       );

  /// Returns a shallow copy of this [CategoryAssessment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CategoryAssessment copyWith({
    String? key,
    String? title,
    int? progress,
    List<_i5fj8w1f.CriterionView>? criteria,
  }) {
    return CategoryAssessment(
      key: key ?? this.key,
      title: title ?? this.title,
      progress: progress ?? this.progress,
      criteria: criteria ?? this.criteria.map((e0) => e0.copyWith()).toList(),
    );
  }
}
