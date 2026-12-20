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
import '../project_contribution.dart' as _iy5c719i;

abstract class ContributionView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ContributionView._({
    required this.contribution,
    required this.projectTitle,
    required this.projectIsSample,
    required this.isProjectOwner,
  });

  factory ContributionView({
    required _iy5c719i.ProjectContribution contribution,
    required String projectTitle,
    required bool projectIsSample,
    required bool isProjectOwner,
  }) = _ContributionViewImpl;

  factory ContributionView.fromJson(Map<String, dynamic> jsonSerialization) {
    return ContributionView(
      contribution: _i032x98e.Protocol()
          .deserialize<_iy5c719i.ProjectContribution>(
            jsonSerialization['contribution'],
          ),
      projectTitle: jsonSerialization['projectTitle'] as String,
      projectIsSample: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['projectIsSample'],
      ),
      isProjectOwner: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isProjectOwner'],
      ),
    );
  }

  _iy5c719i.ProjectContribution contribution;

  String projectTitle;

  bool projectIsSample;

  bool isProjectOwner;

  /// Returns a shallow copy of this [ContributionView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ContributionView copyWith({
    _iy5c719i.ProjectContribution? contribution,
    String? projectTitle,
    bool? projectIsSample,
    bool? isProjectOwner,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ContributionView',
      'contribution': contribution.toJson(),
      'projectTitle': projectTitle,
      'projectIsSample': projectIsSample,
      'isProjectOwner': isProjectOwner,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ContributionView',
      'contribution': contribution.toJsonForProtocol(),
      'projectTitle': projectTitle,
      'projectIsSample': projectIsSample,
      'isProjectOwner': isProjectOwner,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ContributionViewImpl extends ContributionView {
  _ContributionViewImpl({
    required _iy5c719i.ProjectContribution contribution,
    required String projectTitle,
    required bool projectIsSample,
    required bool isProjectOwner,
  }) : super._(
         contribution: contribution,
         projectTitle: projectTitle,
         projectIsSample: projectIsSample,
         isProjectOwner: isProjectOwner,
       );

  /// Returns a shallow copy of this [ContributionView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ContributionView copyWith({
    _iy5c719i.ProjectContribution? contribution,
    String? projectTitle,
    bool? projectIsSample,
    bool? isProjectOwner,
  }) {
    return ContributionView(
      contribution: contribution ?? this.contribution.copyWith(),
      projectTitle: projectTitle ?? this.projectTitle,
      projectIsSample: projectIsSample ?? this.projectIsSample,
      isProjectOwner: isProjectOwner ?? this.isProjectOwner,
    );
  }
}
