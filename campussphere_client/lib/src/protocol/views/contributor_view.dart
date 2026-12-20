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

abstract class ContributorView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ContributorView._({
    required this.contributionId,
    required this.profileId,
    required this.name,
    required this.role,
    this.summary,
    required this.summaryConfirmed,
  });

  factory ContributorView({
    required int contributionId,
    required int profileId,
    required String name,
    required String role,
    String? summary,
    required bool summaryConfirmed,
  }) = _ContributorViewImpl;

  factory ContributorView.fromJson(Map<String, dynamic> jsonSerialization) {
    return ContributorView(
      contributionId: jsonSerialization['contributionId'] as int,
      profileId: jsonSerialization['profileId'] as int,
      name: jsonSerialization['name'] as String,
      role: jsonSerialization['role'] as String,
      summary: jsonSerialization['summary'] as String?,
      summaryConfirmed: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['summaryConfirmed'],
      ),
    );
  }

  int contributionId;

  int profileId;

  String name;

  String role;

  String? summary;

  bool summaryConfirmed;

  /// Returns a shallow copy of this [ContributorView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ContributorView copyWith({
    int? contributionId,
    int? profileId,
    String? name,
    String? role,
    String? summary,
    bool? summaryConfirmed,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ContributorView',
      'contributionId': contributionId,
      'profileId': profileId,
      'name': name,
      'role': role,
      if (summary != null) 'summary': summary,
      'summaryConfirmed': summaryConfirmed,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ContributorView',
      'contributionId': contributionId,
      'profileId': profileId,
      'name': name,
      'role': role,
      if (summary != null) 'summary': summary,
      'summaryConfirmed': summaryConfirmed,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ContributorViewImpl extends ContributorView {
  _ContributorViewImpl({
    required int contributionId,
    required int profileId,
    required String name,
    required String role,
    String? summary,
    required bool summaryConfirmed,
  }) : super._(
         contributionId: contributionId,
         profileId: profileId,
         name: name,
         role: role,
         summary: summary,
         summaryConfirmed: summaryConfirmed,
       );

  /// Returns a shallow copy of this [ContributorView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ContributorView copyWith({
    int? contributionId,
    int? profileId,
    String? name,
    String? role,
    Object? summary = _Undefined,
    bool? summaryConfirmed,
  }) {
    return ContributorView(
      contributionId: contributionId ?? this.contributionId,
      profileId: profileId ?? this.profileId,
      name: name ?? this.name,
      role: role ?? this.role,
      summary: summary is String? ? summary : this.summary,
      summaryConfirmed: summaryConfirmed ?? this.summaryConfirmed,
    );
  }
}
