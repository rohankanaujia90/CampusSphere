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

/// How trustworthy a piece of career evidence is.
/// verified: confirmed by someone else (e.g. a project owner accepted the student).
/// selfReported: declared or checked off by the student.
/// inferred: suggested by indirect signals (e.g. a linked coding profile), not checked.
enum EvidenceSource implements _isc.SerializableModel {
  verified,
  selfReported,
  inferred;

  static EvidenceSource fromJson(String name) {
    switch (name) {
      case 'verified':
        return EvidenceSource.verified;
      case 'selfReported':
        return EvidenceSource.selfReported;
      case 'inferred':
        return EvidenceSource.inferred;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "EvidenceSource"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
