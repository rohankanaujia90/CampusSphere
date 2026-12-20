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
import 'opportunity_type.dart' as _itdbh2xr;

/// A hackathon, competition, internship or workshop (Opportunity Radar).
abstract class Opportunity
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Opportunity._({
    this.id,
    required this.title,
    required this.organizer,
    required this.type,
    required this.domains,
    required this.description,
    required this.eligibility,
    this.officialUrl,
    this.registrationDeadline,
    this.submissionDeadline,
    required this.mode,
    int? teamSizeMin,
    int? teamSizeMax,
    required this.requiredSkills,
    required this.deliverables,
    bool? isSample,
    DateTime? createdAt,
  }) : teamSizeMin = teamSizeMin ?? 1,
       teamSizeMax = teamSizeMax ?? 1,
       isSample = isSample ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory Opportunity({
    int? id,
    required String title,
    required String organizer,
    required _itdbh2xr.OpportunityType type,
    required List<String> domains,
    required String description,
    required String eligibility,
    String? officialUrl,
    DateTime? registrationDeadline,
    DateTime? submissionDeadline,
    required String mode,
    int? teamSizeMin,
    int? teamSizeMax,
    required List<String> requiredSkills,
    required List<String> deliverables,
    bool? isSample,
    DateTime? createdAt,
  }) = _OpportunityImpl;

  factory Opportunity.fromJson(Map<String, dynamic> jsonSerialization) {
    return Opportunity(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      organizer: jsonSerialization['organizer'] as String,
      type: _itdbh2xr.OpportunityType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      domains: _i032x98e.Protocol().deserialize<List<String>>(
        jsonSerialization['domains'],
      ),
      description: jsonSerialization['description'] as String,
      eligibility: jsonSerialization['eligibility'] as String,
      officialUrl: jsonSerialization['officialUrl'] as String?,
      registrationDeadline: jsonSerialization['registrationDeadline'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['registrationDeadline'],
            ),
      submissionDeadline: jsonSerialization['submissionDeadline'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['submissionDeadline'],
            ),
      mode: jsonSerialization['mode'] as String,
      teamSizeMin: jsonSerialization['teamSizeMin'] as int?,
      teamSizeMax: jsonSerialization['teamSizeMax'] as int?,
      requiredSkills: _i032x98e.Protocol().deserialize<List<String>>(
        jsonSerialization['requiredSkills'],
      ),
      deliverables: _i032x98e.Protocol().deserialize<List<String>>(
        jsonSerialization['deliverables'],
      ),
      isSample: jsonSerialization['isSample'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isSample']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String title;

  String organizer;

  _itdbh2xr.OpportunityType type;

  List<String> domains;

  String description;

  String eligibility;

  String? officialUrl;

  DateTime? registrationDeadline;

  DateTime? submissionDeadline;

  /// "Online", "Offline" or "Hybrid", plus location where relevant.
  String mode;

  int teamSizeMin;

  int teamSizeMax;

  List<String> requiredSkills;

  /// Submission items the organizer asks for, e.g. "Demo video".
  List<String> deliverables;

  /// Sample listings carry illustrative dates for the demo; the app tells
  /// students to confirm details on the official site.
  bool isSample;

  DateTime createdAt;

  /// Returns a shallow copy of this [Opportunity]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Opportunity copyWith({
    int? id,
    String? title,
    String? organizer,
    _itdbh2xr.OpportunityType? type,
    List<String>? domains,
    String? description,
    String? eligibility,
    String? officialUrl,
    DateTime? registrationDeadline,
    DateTime? submissionDeadline,
    String? mode,
    int? teamSizeMin,
    int? teamSizeMax,
    List<String>? requiredSkills,
    List<String>? deliverables,
    bool? isSample,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Opportunity',
      if (id != null) 'id': id,
      'title': title,
      'organizer': organizer,
      'type': type.toJson(),
      'domains': domains.toJson(),
      'description': description,
      'eligibility': eligibility,
      if (officialUrl != null) 'officialUrl': officialUrl,
      if (registrationDeadline != null)
        'registrationDeadline': registrationDeadline?.toJson(),
      if (submissionDeadline != null)
        'submissionDeadline': submissionDeadline?.toJson(),
      'mode': mode,
      'teamSizeMin': teamSizeMin,
      'teamSizeMax': teamSizeMax,
      'requiredSkills': requiredSkills.toJson(),
      'deliverables': deliverables.toJson(),
      'isSample': isSample,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Opportunity',
      if (id != null) 'id': id,
      'title': title,
      'organizer': organizer,
      'type': type.toJson(),
      'domains': domains.toJson(),
      'description': description,
      'eligibility': eligibility,
      if (officialUrl != null) 'officialUrl': officialUrl,
      if (registrationDeadline != null)
        'registrationDeadline': registrationDeadline?.toJson(),
      if (submissionDeadline != null)
        'submissionDeadline': submissionDeadline?.toJson(),
      'mode': mode,
      'teamSizeMin': teamSizeMin,
      'teamSizeMax': teamSizeMax,
      'requiredSkills': requiredSkills.toJson(),
      'deliverables': deliverables.toJson(),
      'isSample': isSample,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OpportunityImpl extends Opportunity {
  _OpportunityImpl({
    int? id,
    required String title,
    required String organizer,
    required _itdbh2xr.OpportunityType type,
    required List<String> domains,
    required String description,
    required String eligibility,
    String? officialUrl,
    DateTime? registrationDeadline,
    DateTime? submissionDeadline,
    required String mode,
    int? teamSizeMin,
    int? teamSizeMax,
    required List<String> requiredSkills,
    required List<String> deliverables,
    bool? isSample,
    DateTime? createdAt,
  }) : super._(
         id: id,
         title: title,
         organizer: organizer,
         type: type,
         domains: domains,
         description: description,
         eligibility: eligibility,
         officialUrl: officialUrl,
         registrationDeadline: registrationDeadline,
         submissionDeadline: submissionDeadline,
         mode: mode,
         teamSizeMin: teamSizeMin,
         teamSizeMax: teamSizeMax,
         requiredSkills: requiredSkills,
         deliverables: deliverables,
         isSample: isSample,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Opportunity]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Opportunity copyWith({
    Object? id = _Undefined,
    String? title,
    String? organizer,
    _itdbh2xr.OpportunityType? type,
    List<String>? domains,
    String? description,
    String? eligibility,
    Object? officialUrl = _Undefined,
    Object? registrationDeadline = _Undefined,
    Object? submissionDeadline = _Undefined,
    String? mode,
    int? teamSizeMin,
    int? teamSizeMax,
    List<String>? requiredSkills,
    List<String>? deliverables,
    bool? isSample,
    DateTime? createdAt,
  }) {
    return Opportunity(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      organizer: organizer ?? this.organizer,
      type: type ?? this.type,
      domains: domains ?? this.domains.map((e0) => e0).toList(),
      description: description ?? this.description,
      eligibility: eligibility ?? this.eligibility,
      officialUrl: officialUrl is String? ? officialUrl : this.officialUrl,
      registrationDeadline: registrationDeadline is DateTime?
          ? registrationDeadline
          : this.registrationDeadline,
      submissionDeadline: submissionDeadline is DateTime?
          ? submissionDeadline
          : this.submissionDeadline,
      mode: mode ?? this.mode,
      teamSizeMin: teamSizeMin ?? this.teamSizeMin,
      teamSizeMax: teamSizeMax ?? this.teamSizeMax,
      requiredSkills:
          requiredSkills ?? this.requiredSkills.map((e0) => e0).toList(),
      deliverables: deliverables ?? this.deliverables.map((e0) => e0).toList(),
      isSample: isSample ?? this.isSample,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
