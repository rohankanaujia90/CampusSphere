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

abstract class CareerTrackInfo
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CareerTrackInfo._({
    required this.key,
    required this.title,
    required this.description,
    required this.focusSkills,
  });

  factory CareerTrackInfo({
    required String key,
    required String title,
    required String description,
    required List<String> focusSkills,
  }) = _CareerTrackInfoImpl;

  factory CareerTrackInfo.fromJson(Map<String, dynamic> jsonSerialization) {
    return CareerTrackInfo(
      key: jsonSerialization['key'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      focusSkills: _i032x98e.Protocol().deserialize<List<String>>(
        jsonSerialization['focusSkills'],
      ),
    );
  }

  String key;

  String title;

  String description;

  List<String> focusSkills;

  /// Returns a shallow copy of this [CareerTrackInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CareerTrackInfo copyWith({
    String? key,
    String? title,
    String? description,
    List<String>? focusSkills,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CareerTrackInfo',
      'key': key,
      'title': title,
      'description': description,
      'focusSkills': focusSkills.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CareerTrackInfo',
      'key': key,
      'title': title,
      'description': description,
      'focusSkills': focusSkills.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CareerTrackInfoImpl extends CareerTrackInfo {
  _CareerTrackInfoImpl({
    required String key,
    required String title,
    required String description,
    required List<String> focusSkills,
  }) : super._(
         key: key,
         title: title,
         description: description,
         focusSkills: focusSkills,
       );

  /// Returns a shallow copy of this [CareerTrackInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CareerTrackInfo copyWith({
    String? key,
    String? title,
    String? description,
    List<String>? focusSkills,
  }) {
    return CareerTrackInfo(
      key: key ?? this.key,
      title: title ?? this.title,
      description: description ?? this.description,
      focusSkills: focusSkills ?? this.focusSkills.map((e0) => e0).toList(),
    );
  }
}
