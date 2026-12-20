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
import 'package:campussphere_server/src/generated/protocol.dart' as _i7teguqh;
import 'package:serverpod/serverpod.dart' as _is;
import '../project.dart' as _ina1x9bz;
import '../views/match_result.dart' as _ivbjjhrv;

abstract class FeedItem
    implements _is.SerializableModel, _is.ProtocolSerialization {
  FeedItem._({
    required this.project,
    required this.ownerName,
    required this.ownerYear,
    required this.isLiked,
    required this.isBookmarked,
    required this.openRoleCount,
    required this.match,
  });

  factory FeedItem({
    required _ina1x9bz.Project project,
    required String ownerName,
    required int ownerYear,
    required bool isLiked,
    required bool isBookmarked,
    required int openRoleCount,
    required _ivbjjhrv.MatchResult match,
  }) = _FeedItemImpl;

  factory FeedItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return FeedItem(
      project: _i7teguqh.Protocol().deserialize<_ina1x9bz.Project>(
        jsonSerialization['project'],
      ),
      ownerName: jsonSerialization['ownerName'] as String,
      ownerYear: jsonSerialization['ownerYear'] as int,
      isLiked: _is.BoolJsonExtension.fromJson(jsonSerialization['isLiked']),
      isBookmarked: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isBookmarked'],
      ),
      openRoleCount: jsonSerialization['openRoleCount'] as int,
      match: _i7teguqh.Protocol().deserialize<_ivbjjhrv.MatchResult>(
        jsonSerialization['match'],
      ),
    );
  }

  _ina1x9bz.Project project;

  String ownerName;

  int ownerYear;

  bool isLiked;

  bool isBookmarked;

  int openRoleCount;

  _ivbjjhrv.MatchResult match;

  /// Returns a shallow copy of this [FeedItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  FeedItem copyWith({
    _ina1x9bz.Project? project,
    String? ownerName,
    int? ownerYear,
    bool? isLiked,
    bool? isBookmarked,
    int? openRoleCount,
    _ivbjjhrv.MatchResult? match,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FeedItem',
      'project': project.toJson(),
      'ownerName': ownerName,
      'ownerYear': ownerYear,
      'isLiked': isLiked,
      'isBookmarked': isBookmarked,
      'openRoleCount': openRoleCount,
      'match': match.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FeedItem',
      'project': project.toJsonForProtocol(),
      'ownerName': ownerName,
      'ownerYear': ownerYear,
      'isLiked': isLiked,
      'isBookmarked': isBookmarked,
      'openRoleCount': openRoleCount,
      'match': match.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _FeedItemImpl extends FeedItem {
  _FeedItemImpl({
    required _ina1x9bz.Project project,
    required String ownerName,
    required int ownerYear,
    required bool isLiked,
    required bool isBookmarked,
    required int openRoleCount,
    required _ivbjjhrv.MatchResult match,
  }) : super._(
         project: project,
         ownerName: ownerName,
         ownerYear: ownerYear,
         isLiked: isLiked,
         isBookmarked: isBookmarked,
         openRoleCount: openRoleCount,
         match: match,
       );

  /// Returns a shallow copy of this [FeedItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  FeedItem copyWith({
    _ina1x9bz.Project? project,
    String? ownerName,
    int? ownerYear,
    bool? isLiked,
    bool? isBookmarked,
    int? openRoleCount,
    _ivbjjhrv.MatchResult? match,
  }) {
    return FeedItem(
      project: project ?? this.project.copyWith(),
      ownerName: ownerName ?? this.ownerName,
      ownerYear: ownerYear ?? this.ownerYear,
      isLiked: isLiked ?? this.isLiked,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      openRoleCount: openRoleCount ?? this.openRoleCount,
      match: match ?? this.match.copyWith(),
    );
  }
}
