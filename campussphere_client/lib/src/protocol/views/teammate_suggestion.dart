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

abstract class TeammateSuggestion
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TeammateSuggestion._({
    required this.profileId,
    required this.name,
    required this.year,
    required this.matchingSkills,
  });

  factory TeammateSuggestion({
    required int profileId,
    required String name,
    required int year,
    required List<String> matchingSkills,
  }) = _TeammateSuggestionImpl;

  factory TeammateSuggestion.fromJson(Map<String, dynamic> jsonSerialization) {
    return TeammateSuggestion(
      profileId: jsonSerialization['profileId'] as int,
      name: jsonSerialization['name'] as String,
      year: jsonSerialization['year'] as int,
      matchingSkills: _i032x98e.Protocol().deserialize<List<String>>(
        jsonSerialization['matchingSkills'],
      ),
    );
  }

  int profileId;

  String name;

  int year;

  List<String> matchingSkills;

  /// Returns a shallow copy of this [TeammateSuggestion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TeammateSuggestion copyWith({
    int? profileId,
    String? name,
    int? year,
    List<String>? matchingSkills,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TeammateSuggestion',
      'profileId': profileId,
      'name': name,
      'year': year,
      'matchingSkills': matchingSkills.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TeammateSuggestion',
      'profileId': profileId,
      'name': name,
      'year': year,
      'matchingSkills': matchingSkills.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TeammateSuggestionImpl extends TeammateSuggestion {
  _TeammateSuggestionImpl({
    required int profileId,
    required String name,
    required int year,
    required List<String> matchingSkills,
  }) : super._(
         profileId: profileId,
         name: name,
         year: year,
         matchingSkills: matchingSkills,
       );

  /// Returns a shallow copy of this [TeammateSuggestion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TeammateSuggestion copyWith({
    int? profileId,
    String? name,
    int? year,
    List<String>? matchingSkills,
  }) {
    return TeammateSuggestion(
      profileId: profileId ?? this.profileId,
      name: name ?? this.name,
      year: year ?? this.year,
      matchingSkills:
          matchingSkills ?? this.matchingSkills.map((e0) => e0).toList(),
    );
  }
}
