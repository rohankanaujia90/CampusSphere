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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../evidence_source.dart' as _ihdbib8c;

/// One rubric criterion of a career track and whether it is met.
abstract class CriterionView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CriterionView._({
    required this.key,
    required this.label,
    required this.weight,
    required this.met,
    this.source,
    this.evidence,
  });

  factory CriterionView({
    required String key,
    required String label,
    required int weight,
    required bool met,
    _ihdbib8c.EvidenceSource? source,
    String? evidence,
  }) = _CriterionViewImpl;

  factory CriterionView.fromJson(Map<String, dynamic> jsonSerialization) {
    return CriterionView(
      key: jsonSerialization['key'] as String,
      label: jsonSerialization['label'] as String,
      weight: jsonSerialization['weight'] as int,
      met: _isc.BoolJsonExtension.fromJson(jsonSerialization['met']),
      source: jsonSerialization['source'] == null
          ? null
          : _ihdbib8c.EvidenceSource.fromJson(
              (jsonSerialization['source'] as String),
            ),
      evidence: jsonSerialization['evidence'] as String?,
    );
  }

  String key;

  String label;

  int weight;

  bool met;

  _ihdbib8c.EvidenceSource? source;

  /// What satisfied the criterion, e.g. "You listed Python".
  String? evidence;

  /// Returns a shallow copy of this [CriterionView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CriterionView copyWith({
    String? key,
    String? label,
    int? weight,
    bool? met,
    _ihdbib8c.EvidenceSource? source,
    String? evidence,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CriterionView',
      'key': key,
      'label': label,
      'weight': weight,
      'met': met,
      if (source != null) 'source': source?.toJson(),
      if (evidence != null) 'evidence': evidence,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CriterionView',
      'key': key,
      'label': label,
      'weight': weight,
      'met': met,
      if (source != null) 'source': source?.toJson(),
      if (evidence != null) 'evidence': evidence,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CriterionViewImpl extends CriterionView {
  _CriterionViewImpl({
    required String key,
    required String label,
    required int weight,
    required bool met,
    _ihdbib8c.EvidenceSource? source,
    String? evidence,
  }) : super._(
         key: key,
         label: label,
         weight: weight,
         met: met,
         source: source,
         evidence: evidence,
       );

  /// Returns a shallow copy of this [CriterionView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CriterionView copyWith({
    String? key,
    String? label,
    int? weight,
    bool? met,
    Object? source = _Undefined,
    Object? evidence = _Undefined,
  }) {
    return CriterionView(
      key: key ?? this.key,
      label: label ?? this.label,
      weight: weight ?? this.weight,
      met: met ?? this.met,
      source: source is _ihdbib8c.EvidenceSource? ? source : this.source,
      evidence: evidence is String? ? evidence : this.evidence,
    );
  }
}
