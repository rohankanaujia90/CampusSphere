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
import 'application_status.dart' as _i2bp8qun;

abstract class CollaborationApplication
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CollaborationApplication._({
    this.id,
    required this.vacancyId,
    required this.applicantId,
    required this.message,
    this.portfolioUrl,
    _i2bp8qun.ApplicationStatus? status,
    DateTime? createdAt,
    this.decidedAt,
  }) : status = status ?? _i2bp8qun.ApplicationStatus.pending,
       createdAt = createdAt ?? DateTime.now();

  factory CollaborationApplication({
    int? id,
    required int vacancyId,
    required int applicantId,
    required String message,
    String? portfolioUrl,
    _i2bp8qun.ApplicationStatus? status,
    DateTime? createdAt,
    DateTime? decidedAt,
  }) = _CollaborationApplicationImpl;

  factory CollaborationApplication.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CollaborationApplication(
      id: jsonSerialization['id'] as int?,
      vacancyId: jsonSerialization['vacancyId'] as int,
      applicantId: jsonSerialization['applicantId'] as int,
      message: jsonSerialization['message'] as String,
      portfolioUrl: jsonSerialization['portfolioUrl'] as String?,
      status: jsonSerialization['status'] == null
          ? null
          : _i2bp8qun.ApplicationStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      decidedAt: jsonSerialization['decidedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['decidedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int vacancyId;

  int applicantId;

  String message;

  String? portfolioUrl;

  _i2bp8qun.ApplicationStatus status;

  DateTime createdAt;

  DateTime? decidedAt;

  /// Returns a shallow copy of this [CollaborationApplication]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CollaborationApplication copyWith({
    int? id,
    int? vacancyId,
    int? applicantId,
    String? message,
    String? portfolioUrl,
    _i2bp8qun.ApplicationStatus? status,
    DateTime? createdAt,
    DateTime? decidedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CollaborationApplication',
      if (id != null) 'id': id,
      'vacancyId': vacancyId,
      'applicantId': applicantId,
      'message': message,
      if (portfolioUrl != null) 'portfolioUrl': portfolioUrl,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      if (decidedAt != null) 'decidedAt': decidedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CollaborationApplication',
      if (id != null) 'id': id,
      'vacancyId': vacancyId,
      'applicantId': applicantId,
      'message': message,
      if (portfolioUrl != null) 'portfolioUrl': portfolioUrl,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      if (decidedAt != null) 'decidedAt': decidedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CollaborationApplicationImpl extends CollaborationApplication {
  _CollaborationApplicationImpl({
    int? id,
    required int vacancyId,
    required int applicantId,
    required String message,
    String? portfolioUrl,
    _i2bp8qun.ApplicationStatus? status,
    DateTime? createdAt,
    DateTime? decidedAt,
  }) : super._(
         id: id,
         vacancyId: vacancyId,
         applicantId: applicantId,
         message: message,
         portfolioUrl: portfolioUrl,
         status: status,
         createdAt: createdAt,
         decidedAt: decidedAt,
       );

  /// Returns a shallow copy of this [CollaborationApplication]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CollaborationApplication copyWith({
    Object? id = _Undefined,
    int? vacancyId,
    int? applicantId,
    String? message,
    Object? portfolioUrl = _Undefined,
    _i2bp8qun.ApplicationStatus? status,
    DateTime? createdAt,
    Object? decidedAt = _Undefined,
  }) {
    return CollaborationApplication(
      id: id is int? ? id : this.id,
      vacancyId: vacancyId ?? this.vacancyId,
      applicantId: applicantId ?? this.applicantId,
      message: message ?? this.message,
      portfolioUrl: portfolioUrl is String? ? portfolioUrl : this.portfolioUrl,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      decidedAt: decidedAt is DateTime? ? decidedAt : this.decidedAt,
    );
  }
}
