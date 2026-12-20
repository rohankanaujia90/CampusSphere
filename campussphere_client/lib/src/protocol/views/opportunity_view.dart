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
import '../opportunity.dart' as _i5yn98m3;
import '../saved_opportunity.dart' as _iznsm7hm;
import '../views/match_result.dart' as _ivbjjhrv;

abstract class OpportunityView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OpportunityView._({
    required this.opportunity,
    this.saved,
    required this.match,
    this.nextDeadline,
    this.nextDeadlineLabel,
    this.daysLeft,
  });

  factory OpportunityView({
    required _i5yn98m3.Opportunity opportunity,
    _iznsm7hm.SavedOpportunity? saved,
    required _ivbjjhrv.MatchResult match,
    DateTime? nextDeadline,
    String? nextDeadlineLabel,
    int? daysLeft,
  }) = _OpportunityViewImpl;

  factory OpportunityView.fromJson(Map<String, dynamic> jsonSerialization) {
    return OpportunityView(
      opportunity: _i032x98e.Protocol().deserialize<_i5yn98m3.Opportunity>(
        jsonSerialization['opportunity'],
      ),
      saved: jsonSerialization['saved'] == null
          ? null
          : _i032x98e.Protocol().deserialize<_iznsm7hm.SavedOpportunity>(
              jsonSerialization['saved'],
            ),
      match: _i032x98e.Protocol().deserialize<_ivbjjhrv.MatchResult>(
        jsonSerialization['match'],
      ),
      nextDeadline: jsonSerialization['nextDeadline'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['nextDeadline'],
            ),
      nextDeadlineLabel: jsonSerialization['nextDeadlineLabel'] as String?,
      daysLeft: jsonSerialization['daysLeft'] as int?,
    );
  }

  _i5yn98m3.Opportunity opportunity;

  _iznsm7hm.SavedOpportunity? saved;

  _ivbjjhrv.MatchResult match;

  /// Next upcoming deadline and what it is for ("Registration"/"Submission").
  DateTime? nextDeadline;

  String? nextDeadlineLabel;

  int? daysLeft;

  /// Returns a shallow copy of this [OpportunityView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OpportunityView copyWith({
    _i5yn98m3.Opportunity? opportunity,
    _iznsm7hm.SavedOpportunity? saved,
    _ivbjjhrv.MatchResult? match,
    DateTime? nextDeadline,
    String? nextDeadlineLabel,
    int? daysLeft,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OpportunityView',
      'opportunity': opportunity.toJson(),
      if (saved != null) 'saved': saved?.toJson(),
      'match': match.toJson(),
      if (nextDeadline != null) 'nextDeadline': nextDeadline?.toJson(),
      if (nextDeadlineLabel != null) 'nextDeadlineLabel': nextDeadlineLabel,
      if (daysLeft != null) 'daysLeft': daysLeft,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OpportunityView',
      'opportunity': opportunity.toJsonForProtocol(),
      if (saved != null) 'saved': saved?.toJsonForProtocol(),
      'match': match.toJsonForProtocol(),
      if (nextDeadline != null) 'nextDeadline': nextDeadline?.toJson(),
      if (nextDeadlineLabel != null) 'nextDeadlineLabel': nextDeadlineLabel,
      if (daysLeft != null) 'daysLeft': daysLeft,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OpportunityViewImpl extends OpportunityView {
  _OpportunityViewImpl({
    required _i5yn98m3.Opportunity opportunity,
    _iznsm7hm.SavedOpportunity? saved,
    required _ivbjjhrv.MatchResult match,
    DateTime? nextDeadline,
    String? nextDeadlineLabel,
    int? daysLeft,
  }) : super._(
         opportunity: opportunity,
         saved: saved,
         match: match,
         nextDeadline: nextDeadline,
         nextDeadlineLabel: nextDeadlineLabel,
         daysLeft: daysLeft,
       );

  /// Returns a shallow copy of this [OpportunityView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OpportunityView copyWith({
    _i5yn98m3.Opportunity? opportunity,
    Object? saved = _Undefined,
    _ivbjjhrv.MatchResult? match,
    Object? nextDeadline = _Undefined,
    Object? nextDeadlineLabel = _Undefined,
    Object? daysLeft = _Undefined,
  }) {
    return OpportunityView(
      opportunity: opportunity ?? this.opportunity.copyWith(),
      saved: saved is _iznsm7hm.SavedOpportunity?
          ? saved
          : this.saved?.copyWith(),
      match: match ?? this.match.copyWith(),
      nextDeadline: nextDeadline is DateTime?
          ? nextDeadline
          : this.nextDeadline,
      nextDeadlineLabel: nextDeadlineLabel is String?
          ? nextDeadlineLabel
          : this.nextDeadlineLabel,
      daysLeft: daysLeft is int? ? daysLeft : this.daysLeft,
    );
  }
}
