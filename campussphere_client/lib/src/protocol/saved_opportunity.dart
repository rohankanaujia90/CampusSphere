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
import 'tracking_status.dart' as _id6ff1sp;

abstract class SavedOpportunity
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SavedOpportunity._({
    this.id,
    required this.profileId,
    required this.opportunityId,
    _id6ff1sp.TrackingStatus? status,
    DateTime? savedAt,
  }) : status = status ?? _id6ff1sp.TrackingStatus.saved,
       savedAt = savedAt ?? DateTime.now();

  factory SavedOpportunity({
    int? id,
    required int profileId,
    required int opportunityId,
    _id6ff1sp.TrackingStatus? status,
    DateTime? savedAt,
  }) = _SavedOpportunityImpl;

  factory SavedOpportunity.fromJson(Map<String, dynamic> jsonSerialization) {
    return SavedOpportunity(
      id: jsonSerialization['id'] as int?,
      profileId: jsonSerialization['profileId'] as int,
      opportunityId: jsonSerialization['opportunityId'] as int,
      status: jsonSerialization['status'] == null
          ? null
          : _id6ff1sp.TrackingStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      savedAt: jsonSerialization['savedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['savedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int profileId;

  int opportunityId;

  _id6ff1sp.TrackingStatus status;

  DateTime savedAt;

  /// Returns a shallow copy of this [SavedOpportunity]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SavedOpportunity copyWith({
    int? id,
    int? profileId,
    int? opportunityId,
    _id6ff1sp.TrackingStatus? status,
    DateTime? savedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SavedOpportunity',
      if (id != null) 'id': id,
      'profileId': profileId,
      'opportunityId': opportunityId,
      'status': status.toJson(),
      'savedAt': savedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SavedOpportunity',
      if (id != null) 'id': id,
      'profileId': profileId,
      'opportunityId': opportunityId,
      'status': status.toJson(),
      'savedAt': savedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SavedOpportunityImpl extends SavedOpportunity {
  _SavedOpportunityImpl({
    int? id,
    required int profileId,
    required int opportunityId,
    _id6ff1sp.TrackingStatus? status,
    DateTime? savedAt,
  }) : super._(
         id: id,
         profileId: profileId,
         opportunityId: opportunityId,
         status: status,
         savedAt: savedAt,
       );

  /// Returns a shallow copy of this [SavedOpportunity]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SavedOpportunity copyWith({
    Object? id = _Undefined,
    int? profileId,
    int? opportunityId,
    _id6ff1sp.TrackingStatus? status,
    DateTime? savedAt,
  }) {
    return SavedOpportunity(
      id: id is int? ? id : this.id,
      profileId: profileId ?? this.profileId,
      opportunityId: opportunityId ?? this.opportunityId,
      status: status ?? this.status,
      savedAt: savedAt ?? this.savedAt,
    );
  }
}
