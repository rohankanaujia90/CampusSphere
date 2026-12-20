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
import '../project_comment.dart' as _i0a2mr66;
import '../student_profile.dart' as _iwr83r5p;
import '../views/contributor_view.dart' as _i0zm1jpj;
import '../views/feed_item.dart' as _i99pgbcs;
import '../views/vacancy_view.dart' as _iikfa11z;

abstract class ProjectDetail
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProjectDetail._({
    required this.project,
    required this.owner,
    required this.isOwner,
    required this.isLiked,
    required this.isBookmarked,
    required this.vacancies,
    required this.team,
    required this.comments,
    required this.relatedProjects,
  });

  factory ProjectDetail({
    required _ina1x9bz.Project project,
    required _iwr83r5p.StudentProfile owner,
    required bool isOwner,
    required bool isLiked,
    required bool isBookmarked,
    required List<_iikfa11z.VacancyView> vacancies,
    required List<_i0zm1jpj.ContributorView> team,
    required List<_i0a2mr66.ProjectComment> comments,
    required List<_i99pgbcs.FeedItem> relatedProjects,
  }) = _ProjectDetailImpl;

  factory ProjectDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProjectDetail(
      project: _i032x98e.Protocol().deserialize<_ina1x9bz.Project>(
        jsonSerialization['project'],
      ),
      owner: _i032x98e.Protocol().deserialize<_iwr83r5p.StudentProfile>(
        jsonSerialization['owner'],
      ),
      isOwner: _isc.BoolJsonExtension.fromJson(jsonSerialization['isOwner']),
      isLiked: _isc.BoolJsonExtension.fromJson(jsonSerialization['isLiked']),
      isBookmarked: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isBookmarked'],
      ),
      vacancies: _i032x98e.Protocol().deserialize<List<_iikfa11z.VacancyView>>(
        jsonSerialization['vacancies'],
      ),
      team: _i032x98e.Protocol().deserialize<List<_i0zm1jpj.ContributorView>>(
        jsonSerialization['team'],
      ),
      comments: _i032x98e.Protocol()
          .deserialize<List<_i0a2mr66.ProjectComment>>(
            jsonSerialization['comments'],
          ),
      relatedProjects: _i032x98e.Protocol()
          .deserialize<List<_i99pgbcs.FeedItem>>(
            jsonSerialization['relatedProjects'],
          ),
    );
  }

  _ina1x9bz.Project project;

  _iwr83r5p.StudentProfile owner;

  bool isOwner;

  bool isLiked;

  bool isBookmarked;

  List<_iikfa11z.VacancyView> vacancies;

  List<_i0zm1jpj.ContributorView> team;

  List<_i0a2mr66.ProjectComment> comments;

  /// Other projects sharing technologies with this one: possible
  /// collaborations, not claims of duplication.
  List<_i99pgbcs.FeedItem> relatedProjects;

  /// Returns a shallow copy of this [ProjectDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProjectDetail copyWith({
    _ina1x9bz.Project? project,
    _iwr83r5p.StudentProfile? owner,
    bool? isOwner,
    bool? isLiked,
    bool? isBookmarked,
    List<_iikfa11z.VacancyView>? vacancies,
    List<_i0zm1jpj.ContributorView>? team,
    List<_i0a2mr66.ProjectComment>? comments,
    List<_i99pgbcs.FeedItem>? relatedProjects,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProjectDetail',
      'project': project.toJson(),
      'owner': owner.toJson(),
      'isOwner': isOwner,
      'isLiked': isLiked,
      'isBookmarked': isBookmarked,
      'vacancies': vacancies.toJson(valueToJson: (v) => v.toJson()),
      'team': team.toJson(valueToJson: (v) => v.toJson()),
      'comments': comments.toJson(valueToJson: (v) => v.toJson()),
      'relatedProjects': relatedProjects.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProjectDetail',
      'project': project.toJsonForProtocol(),
      'owner': owner.toJsonForProtocol(),
      'isOwner': isOwner,
      'isLiked': isLiked,
      'isBookmarked': isBookmarked,
      'vacancies': vacancies.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'team': team.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'comments': comments.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'relatedProjects': relatedProjects.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ProjectDetailImpl extends ProjectDetail {
  _ProjectDetailImpl({
    required _ina1x9bz.Project project,
    required _iwr83r5p.StudentProfile owner,
    required bool isOwner,
    required bool isLiked,
    required bool isBookmarked,
    required List<_iikfa11z.VacancyView> vacancies,
    required List<_i0zm1jpj.ContributorView> team,
    required List<_i0a2mr66.ProjectComment> comments,
    required List<_i99pgbcs.FeedItem> relatedProjects,
  }) : super._(
         project: project,
         owner: owner,
         isOwner: isOwner,
         isLiked: isLiked,
         isBookmarked: isBookmarked,
         vacancies: vacancies,
         team: team,
         comments: comments,
         relatedProjects: relatedProjects,
       );

  /// Returns a shallow copy of this [ProjectDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProjectDetail copyWith({
    _ina1x9bz.Project? project,
    _iwr83r5p.StudentProfile? owner,
    bool? isOwner,
    bool? isLiked,
    bool? isBookmarked,
    List<_iikfa11z.VacancyView>? vacancies,
    List<_i0zm1jpj.ContributorView>? team,
    List<_i0a2mr66.ProjectComment>? comments,
    List<_i99pgbcs.FeedItem>? relatedProjects,
  }) {
    return ProjectDetail(
      project: project ?? this.project.copyWith(),
      owner: owner ?? this.owner.copyWith(),
      isOwner: isOwner ?? this.isOwner,
      isLiked: isLiked ?? this.isLiked,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      vacancies:
          vacancies ?? this.vacancies.map((e0) => e0.copyWith()).toList(),
      team: team ?? this.team.map((e0) => e0.copyWith()).toList(),
      comments: comments ?? this.comments.map((e0) => e0.copyWith()).toList(),
      relatedProjects:
          relatedProjects ??
          this.relatedProjects.map((e0) => e0.copyWith()).toList(),
    );
  }
}
