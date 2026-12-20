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

/// Explainable compatibility between a student and a role or opportunity.
abstract class MatchResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MatchResult._({
    required this.score,
    required this.matchedSkills,
    required this.missingSkills,
    required this.reasons,
    required this.isStretch,
  });

  factory MatchResult({
    required int score,
    required List<String> matchedSkills,
    required List<String> missingSkills,
    required List<String> reasons,
    required bool isStretch,
  }) = _MatchResultImpl;

  factory MatchResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return MatchResult(
      score: jsonSerialization['score'] as int,
      matchedSkills: _i032x98e.Protocol().deserialize<List<String>>(
        jsonSerialization['matchedSkills'],
      ),
      missingSkills: _i032x98e.Protocol().deserialize<List<String>>(
        jsonSerialization['missingSkills'],
      ),
      reasons: _i032x98e.Protocol().deserialize<List<String>>(
        jsonSerialization['reasons'],
      ),
      isStretch: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isStretch'],
      ),
    );
  }

  /// 0-100, share of the requirements the student already covers.
  int score;

  List<String> matchedSkills;

  List<String> missingSkills;

  /// Plain-language reasons, e.g. "Fits your 6 h/week availability".
  List<String> reasons;

  /// True when the student covers some but not all required skills and the
  /// role welcomes learners: a chance to grow, not only a fit.
  bool isStretch;

  /// Returns a shallow copy of this [MatchResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MatchResult copyWith({
    int? score,
    List<String>? matchedSkills,
    List<String>? missingSkills,
    List<String>? reasons,
    bool? isStretch,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MatchResult',
      'score': score,
      'matchedSkills': matchedSkills.toJson(),
      'missingSkills': missingSkills.toJson(),
      'reasons': reasons.toJson(),
      'isStretch': isStretch,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MatchResult',
      'score': score,
      'matchedSkills': matchedSkills.toJson(),
      'missingSkills': missingSkills.toJson(),
      'reasons': reasons.toJson(),
      'isStretch': isStretch,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MatchResultImpl extends MatchResult {
  _MatchResultImpl({
    required int score,
    required List<String> matchedSkills,
    required List<String> missingSkills,
    required List<String> reasons,
    required bool isStretch,
  }) : super._(
         score: score,
         matchedSkills: matchedSkills,
         missingSkills: missingSkills,
         reasons: reasons,
         isStretch: isStretch,
       );

  /// Returns a shallow copy of this [MatchResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MatchResult copyWith({
    int? score,
    List<String>? matchedSkills,
    List<String>? missingSkills,
    List<String>? reasons,
    bool? isStretch,
  }) {
    return MatchResult(
      score: score ?? this.score,
      matchedSkills:
          matchedSkills ?? this.matchedSkills.map((e0) => e0).toList(),
      missingSkills:
          missingSkills ?? this.missingSkills.map((e0) => e0).toList(),
      reasons: reasons ?? this.reasons.map((e0) => e0).toList(),
      isStretch: isStretch ?? this.isStretch,
    );
  }
}
