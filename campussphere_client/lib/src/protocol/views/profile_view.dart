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
import '../project.dart' as _ina1x9bz;
import '../student_profile.dart' as _iwr83r5p;
import '../views/contribution_view.dart' as _i62i83t8;

abstract class ProfileView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProfileView._({
    required this.profile,
    required this.isMe,
    required this.projects,
    required this.contributions,
  });

  factory ProfileView({
    required _iwr83r5p.StudentProfile profile,
    required bool isMe,
    required List<_ina1x9bz.Project> projects,
    required List<_i62i83t8.ContributionView> contributions,
  }) = _ProfileViewImpl;

  factory ProfileView.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProfileView(
      profile: _i032x98e.Protocol().deserialize<_iwr83r5p.StudentProfile>(
        jsonSerialization['profile'],
      ),
      isMe: _isc.BoolJsonExtension.fromJson(jsonSerialization['isMe']),
      projects: _i032x98e.Protocol().deserialize<List<_ina1x9bz.Project>>(
        jsonSerialization['projects'],
      ),
      contributions: _i032x98e.Protocol()
          .deserialize<List<_i62i83t8.ContributionView>>(
            jsonSerialization['contributions'],
          ),
    );
  }

  _iwr83r5p.StudentProfile profile;

  bool isMe;

  List<_ina1x9bz.Project> projects;

  List<_i62i83t8.ContributionView> contributions;

  /// Returns a shallow copy of this [ProfileView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProfileView copyWith({
    _iwr83r5p.StudentProfile? profile,
    bool? isMe,
    List<_ina1x9bz.Project>? projects,
    List<_i62i83t8.ContributionView>? contributions,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProfileView',
      'profile': profile.toJson(),
      'isMe': isMe,
      'projects': projects.toJson(valueToJson: (v) => v.toJson()),
      'contributions': contributions.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProfileView',
      'profile': profile.toJsonForProtocol(),
      'isMe': isMe,
      'projects': projects.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'contributions': contributions.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ProfileViewImpl extends ProfileView {
  _ProfileViewImpl({
    required _iwr83r5p.StudentProfile profile,
    required bool isMe,
    required List<_ina1x9bz.Project> projects,
    required List<_i62i83t8.ContributionView> contributions,
  }) : super._(
         profile: profile,
         isMe: isMe,
         projects: projects,
         contributions: contributions,
       );

  /// Returns a shallow copy of this [ProfileView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProfileView copyWith({
    _iwr83r5p.StudentProfile? profile,
    bool? isMe,
    List<_ina1x9bz.Project>? projects,
    List<_i62i83t8.ContributionView>? contributions,
  }) {
    return ProfileView(
      profile: profile ?? this.profile.copyWith(),
      isMe: isMe ?? this.isMe,
      projects: projects ?? this.projects.map((e0) => e0.copyWith()).toList(),
      contributions:
          contributions ??
          this.contributions.map((e0) => e0.copyWith()).toList(),
    );
  }
}
