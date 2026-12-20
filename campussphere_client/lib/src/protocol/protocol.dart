/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:campussphere_client/src/protocol/project_vacancy.dart'
    as _iwlq9t3h;
import 'package:campussphere_client/src/protocol/roadmap_task.dart'
    as _ib6lemdq;
import 'package:campussphere_client/src/protocol/views/application_view.dart'
    as _iyma1z36;
import 'package:campussphere_client/src/protocol/views/career_track_info.dart'
    as _i7nsjrjj;
import 'package:campussphere_client/src/protocol/views/feed_item.dart'
    as _ih8fygb8;
import 'package:campussphere_client/src/protocol/views/opportunity_view.dart'
    as _i0b1o517;
import 'package:campussphere_client/src/protocol/views/prep_plan.dart'
    as _i1q1n3tz;
import 'package:campussphere_client/src/protocol/views/vacancy_view.dart'
    as _i4m5p9wl;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'application_status.dart' as _i2bp8qun;
import 'campus_exception.dart' as _ie2in7tm;
import 'collaboration_application.dart' as _iysys56i;
import 'evidence_source.dart' as _i2ue7zw9;
import 'opportunity.dart' as _i8ku4jdr;
import 'opportunity_type.dart' as _itdbh2xr;
import 'preparation_task.dart' as _injyp6g3;
import 'project.dart' as _ifiazq2p;
import 'project_bookmark.dart' as _ifg9w1by;
import 'project_comment.dart' as _ibr7hw6j;
import 'project_contribution.dart' as _i7o84ukw;
import 'project_like.dart' as _i0kq18dw;
import 'project_stage.dart' as _ipte9d19;
import 'project_vacancy.dart' as _ig1dz44r;
import 'roadmap_task.dart' as _ig68rw7y;
import 'saved_opportunity.dart' as _izwvxezl;
import 'student_profile.dart' as _iovtxv26;
import 'tracking_status.dart' as _id6ff1sp;
import 'vacancy_status.dart' as _ixmsapj4;
import 'views/application_view.dart' as _iakfndtv;
import 'views/career_assessment.dart' as _ijxqhved;
import 'views/career_track_info.dart' as _ilv7x5p9;
import 'views/category_assessment.dart' as _i2mq8mea;
import 'views/contribution_view.dart' as _i6k9xbru;
import 'views/contributor_view.dart' as _isx2v394;
import 'views/criterion_view.dart' as _ilysp8qi;
import 'views/feed_item.dart' as _ifw7j3j6;
import 'views/match_result.dart' as _igi3ggh8;
import 'views/opportunity_view.dart' as _i5kdbxnw;
import 'views/prep_plan.dart' as _isx5kdvo;
import 'views/profile_view.dart' as _ids39x4u;
import 'views/project_detail.dart' as _ilplxfsw;
import 'views/teammate_suggestion.dart' as _ig3br35i;
import 'views/vacancy_view.dart' as _ipjpqdff;
export 'application_status.dart';
export 'campus_exception.dart';
export 'collaboration_application.dart';
export 'evidence_source.dart';
export 'opportunity.dart';
export 'opportunity_type.dart';
export 'preparation_task.dart';
export 'project.dart';
export 'project_bookmark.dart';
export 'project_comment.dart';
export 'project_contribution.dart';
export 'project_like.dart';
export 'project_stage.dart';
export 'project_vacancy.dart';
export 'roadmap_task.dart';
export 'saved_opportunity.dart';
export 'student_profile.dart';
export 'tracking_status.dart';
export 'vacancy_status.dart';
export 'views/application_view.dart';
export 'views/career_assessment.dart';
export 'views/career_track_info.dart';
export 'views/category_assessment.dart';
export 'views/contribution_view.dart';
export 'views/contributor_view.dart';
export 'views/criterion_view.dart';
export 'views/feed_item.dart';
export 'views/match_result.dart';
export 'views/opportunity_view.dart';
export 'views/prep_plan.dart';
export 'views/profile_view.dart';
export 'views/project_detail.dart';
export 'views/teammate_suggestion.dart';
export 'views/vacancy_view.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  static String? getClassNameFromObjectJson(dynamic data) {
    if (data is! Map) return null;
    final className = data['__className__'] as String?;
    return className;
  }

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;

    final dataClassName = getClassNameFromObjectJson(data);
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i2bp8qun.ApplicationStatus) {
      return _i2bp8qun.ApplicationStatus.fromJson(data) as T;
    }
    if (t == _ie2in7tm.CampusException) {
      return _ie2in7tm.CampusException.fromJson(data) as T;
    }
    if (t == _iysys56i.CollaborationApplication) {
      return _iysys56i.CollaborationApplication.fromJson(data) as T;
    }
    if (t == _i2ue7zw9.EvidenceSource) {
      return _i2ue7zw9.EvidenceSource.fromJson(data) as T;
    }
    if (t == _i8ku4jdr.Opportunity) {
      return _i8ku4jdr.Opportunity.fromJson(data) as T;
    }
    if (t == _itdbh2xr.OpportunityType) {
      return _itdbh2xr.OpportunityType.fromJson(data) as T;
    }
    if (t == _injyp6g3.PreparationTask) {
      return _injyp6g3.PreparationTask.fromJson(data) as T;
    }
    if (t == _ifiazq2p.Project) {
      return _ifiazq2p.Project.fromJson(data) as T;
    }
    if (t == _ifg9w1by.ProjectBookmark) {
      return _ifg9w1by.ProjectBookmark.fromJson(data) as T;
    }
    if (t == _ibr7hw6j.ProjectComment) {
      return _ibr7hw6j.ProjectComment.fromJson(data) as T;
    }
    if (t == _i7o84ukw.ProjectContribution) {
      return _i7o84ukw.ProjectContribution.fromJson(data) as T;
    }
    if (t == _i0kq18dw.ProjectLike) {
      return _i0kq18dw.ProjectLike.fromJson(data) as T;
    }
    if (t == _ipte9d19.ProjectStage) {
      return _ipte9d19.ProjectStage.fromJson(data) as T;
    }
    if (t == _ig1dz44r.ProjectVacancy) {
      return _ig1dz44r.ProjectVacancy.fromJson(data) as T;
    }
    if (t == _ig68rw7y.RoadmapTask) {
      return _ig68rw7y.RoadmapTask.fromJson(data) as T;
    }
    if (t == _izwvxezl.SavedOpportunity) {
      return _izwvxezl.SavedOpportunity.fromJson(data) as T;
    }
    if (t == _iovtxv26.StudentProfile) {
      return _iovtxv26.StudentProfile.fromJson(data) as T;
    }
    if (t == _id6ff1sp.TrackingStatus) {
      return _id6ff1sp.TrackingStatus.fromJson(data) as T;
    }
    if (t == _ixmsapj4.VacancyStatus) {
      return _ixmsapj4.VacancyStatus.fromJson(data) as T;
    }
    if (t == _iakfndtv.ApplicationView) {
      return _iakfndtv.ApplicationView.fromJson(data) as T;
    }
    if (t == _ijxqhved.CareerAssessment) {
      return _ijxqhved.CareerAssessment.fromJson(data) as T;
    }
    if (t == _ilv7x5p9.CareerTrackInfo) {
      return _ilv7x5p9.CareerTrackInfo.fromJson(data) as T;
    }
    if (t == _i2mq8mea.CategoryAssessment) {
      return _i2mq8mea.CategoryAssessment.fromJson(data) as T;
    }
    if (t == _i6k9xbru.ContributionView) {
      return _i6k9xbru.ContributionView.fromJson(data) as T;
    }
    if (t == _isx2v394.ContributorView) {
      return _isx2v394.ContributorView.fromJson(data) as T;
    }
    if (t == _ilysp8qi.CriterionView) {
      return _ilysp8qi.CriterionView.fromJson(data) as T;
    }
    if (t == _ifw7j3j6.FeedItem) {
      return _ifw7j3j6.FeedItem.fromJson(data) as T;
    }
    if (t == _igi3ggh8.MatchResult) {
      return _igi3ggh8.MatchResult.fromJson(data) as T;
    }
    if (t == _i5kdbxnw.OpportunityView) {
      return _i5kdbxnw.OpportunityView.fromJson(data) as T;
    }
    if (t == _isx5kdvo.PrepPlan) {
      return _isx5kdvo.PrepPlan.fromJson(data) as T;
    }
    if (t == _ids39x4u.ProfileView) {
      return _ids39x4u.ProfileView.fromJson(data) as T;
    }
    if (t == _ilplxfsw.ProjectDetail) {
      return _ilplxfsw.ProjectDetail.fromJson(data) as T;
    }
    if (t == _ig3br35i.TeammateSuggestion) {
      return _ig3br35i.TeammateSuggestion.fromJson(data) as T;
    }
    if (t == _ipjpqdff.VacancyView) {
      return _ipjpqdff.VacancyView.fromJson(data) as T;
    }
    if (t == _isc.getType<_i2bp8qun.ApplicationStatus?>()) {
      return (data != null ? _i2bp8qun.ApplicationStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ie2in7tm.CampusException?>()) {
      return (data != null ? _ie2in7tm.CampusException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iysys56i.CollaborationApplication?>()) {
      return (data != null
              ? _iysys56i.CollaborationApplication.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i2ue7zw9.EvidenceSource?>()) {
      return (data != null ? _i2ue7zw9.EvidenceSource.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i8ku4jdr.Opportunity?>()) {
      return (data != null ? _i8ku4jdr.Opportunity.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_itdbh2xr.OpportunityType?>()) {
      return (data != null ? _itdbh2xr.OpportunityType.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_injyp6g3.PreparationTask?>()) {
      return (data != null ? _injyp6g3.PreparationTask.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ifiazq2p.Project?>()) {
      return (data != null ? _ifiazq2p.Project.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ifg9w1by.ProjectBookmark?>()) {
      return (data != null ? _ifg9w1by.ProjectBookmark.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ibr7hw6j.ProjectComment?>()) {
      return (data != null ? _ibr7hw6j.ProjectComment.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i7o84ukw.ProjectContribution?>()) {
      return (data != null
              ? _i7o84ukw.ProjectContribution.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i0kq18dw.ProjectLike?>()) {
      return (data != null ? _i0kq18dw.ProjectLike.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ipte9d19.ProjectStage?>()) {
      return (data != null ? _ipte9d19.ProjectStage.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ig1dz44r.ProjectVacancy?>()) {
      return (data != null ? _ig1dz44r.ProjectVacancy.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ig68rw7y.RoadmapTask?>()) {
      return (data != null ? _ig68rw7y.RoadmapTask.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izwvxezl.SavedOpportunity?>()) {
      return (data != null ? _izwvxezl.SavedOpportunity.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iovtxv26.StudentProfile?>()) {
      return (data != null ? _iovtxv26.StudentProfile.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_id6ff1sp.TrackingStatus?>()) {
      return (data != null ? _id6ff1sp.TrackingStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ixmsapj4.VacancyStatus?>()) {
      return (data != null ? _ixmsapj4.VacancyStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iakfndtv.ApplicationView?>()) {
      return (data != null ? _iakfndtv.ApplicationView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ijxqhved.CareerAssessment?>()) {
      return (data != null ? _ijxqhved.CareerAssessment.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ilv7x5p9.CareerTrackInfo?>()) {
      return (data != null ? _ilv7x5p9.CareerTrackInfo.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i2mq8mea.CategoryAssessment?>()) {
      return (data != null ? _i2mq8mea.CategoryAssessment.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i6k9xbru.ContributionView?>()) {
      return (data != null ? _i6k9xbru.ContributionView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_isx2v394.ContributorView?>()) {
      return (data != null ? _isx2v394.ContributorView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ilysp8qi.CriterionView?>()) {
      return (data != null ? _ilysp8qi.CriterionView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ifw7j3j6.FeedItem?>()) {
      return (data != null ? _ifw7j3j6.FeedItem.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_igi3ggh8.MatchResult?>()) {
      return (data != null ? _igi3ggh8.MatchResult.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i5kdbxnw.OpportunityView?>()) {
      return (data != null ? _i5kdbxnw.OpportunityView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_isx5kdvo.PrepPlan?>()) {
      return (data != null ? _isx5kdvo.PrepPlan.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ids39x4u.ProfileView?>()) {
      return (data != null ? _ids39x4u.ProfileView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ilplxfsw.ProjectDetail?>()) {
      return (data != null ? _ilplxfsw.ProjectDetail.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ig3br35i.TeammateSuggestion?>()) {
      return (data != null ? _ig3br35i.TeammateSuggestion.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ipjpqdff.VacancyView?>()) {
      return (data != null ? _ipjpqdff.VacancyView.fromJson(data) : null) as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i2mq8mea.CategoryAssessment>) {
      return (data as List)
              .map((e) => deserialize<_i2mq8mea.CategoryAssessment>(e))
              .toList()
          as T;
    }
    if (t == List<_ifw7j3j6.FeedItem>) {
      return (data as List)
              .map((e) => deserialize<_ifw7j3j6.FeedItem>(e))
              .toList()
          as T;
    }
    if (t == List<_ilysp8qi.CriterionView>) {
      return (data as List)
              .map((e) => deserialize<_ilysp8qi.CriterionView>(e))
              .toList()
          as T;
    }
    if (t == List<_injyp6g3.PreparationTask>) {
      return (data as List)
              .map((e) => deserialize<_injyp6g3.PreparationTask>(e))
              .toList()
          as T;
    }
    if (t == List<_ig3br35i.TeammateSuggestion>) {
      return (data as List)
              .map((e) => deserialize<_ig3br35i.TeammateSuggestion>(e))
              .toList()
          as T;
    }
    if (t == List<_ifiazq2p.Project>) {
      return (data as List)
              .map((e) => deserialize<_ifiazq2p.Project>(e))
              .toList()
          as T;
    }
    if (t == List<_i6k9xbru.ContributionView>) {
      return (data as List)
              .map((e) => deserialize<_i6k9xbru.ContributionView>(e))
              .toList()
          as T;
    }
    if (t == List<_ipjpqdff.VacancyView>) {
      return (data as List)
              .map((e) => deserialize<_ipjpqdff.VacancyView>(e))
              .toList()
          as T;
    }
    if (t == List<_isx2v394.ContributorView>) {
      return (data as List)
              .map((e) => deserialize<_isx2v394.ContributorView>(e))
              .toList()
          as T;
    }
    if (t == List<_ibr7hw6j.ProjectComment>) {
      return (data as List)
              .map((e) => deserialize<_ibr7hw6j.ProjectComment>(e))
              .toList()
          as T;
    }
    if (t == List<_ib6lemdq.RoadmapTask>) {
      return (data as List)
              .map((e) => deserialize<_ib6lemdq.RoadmapTask>(e))
              .toList()
          as T;
    }
    if (t == List<_i0b1o517.OpportunityView>) {
      return (data as List)
              .map((e) => deserialize<_i0b1o517.OpportunityView>(e))
              .toList()
          as T;
    }
    if (t == List<_i1q1n3tz.PrepPlan>) {
      return (data as List)
              .map((e) => deserialize<_i1q1n3tz.PrepPlan>(e))
              .toList()
          as T;
    }
    if (t == List<_i7nsjrjj.CareerTrackInfo>) {
      return (data as List)
              .map((e) => deserialize<_i7nsjrjj.CareerTrackInfo>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_ih8fygb8.FeedItem>) {
      return (data as List)
              .map((e) => deserialize<_ih8fygb8.FeedItem>(e))
              .toList()
          as T;
    }
    if (t == List<_iwlq9t3h.ProjectVacancy>) {
      return (data as List)
              .map((e) => deserialize<_iwlq9t3h.ProjectVacancy>(e))
              .toList()
          as T;
    }
    if (t == List<_i4m5p9wl.VacancyView>) {
      return (data as List)
              .map((e) => deserialize<_i4m5p9wl.VacancyView>(e))
              .toList()
          as T;
    }
    if (t == List<_iyma1z36.ApplicationView>) {
      return (data as List)
              .map((e) => deserialize<_iyma1z36.ApplicationView>(e))
              .toList()
          as T;
    }
    try {
      return _iaic.Protocol().deserialize<T>(data, t);
    } on _isc.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _iacc.Protocol().deserialize<T>(data, t);
    } on _isc.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i2bp8qun.ApplicationStatus => 'ApplicationStatus',
      _ie2in7tm.CampusException => 'CampusException',
      _iysys56i.CollaborationApplication => 'CollaborationApplication',
      _i2ue7zw9.EvidenceSource => 'EvidenceSource',
      _i8ku4jdr.Opportunity => 'Opportunity',
      _itdbh2xr.OpportunityType => 'OpportunityType',
      _injyp6g3.PreparationTask => 'PreparationTask',
      _ifiazq2p.Project => 'Project',
      _ifg9w1by.ProjectBookmark => 'ProjectBookmark',
      _ibr7hw6j.ProjectComment => 'ProjectComment',
      _i7o84ukw.ProjectContribution => 'ProjectContribution',
      _i0kq18dw.ProjectLike => 'ProjectLike',
      _ipte9d19.ProjectStage => 'ProjectStage',
      _ig1dz44r.ProjectVacancy => 'ProjectVacancy',
      _ig68rw7y.RoadmapTask => 'RoadmapTask',
      _izwvxezl.SavedOpportunity => 'SavedOpportunity',
      _iovtxv26.StudentProfile => 'StudentProfile',
      _id6ff1sp.TrackingStatus => 'TrackingStatus',
      _ixmsapj4.VacancyStatus => 'VacancyStatus',
      _iakfndtv.ApplicationView => 'ApplicationView',
      _ijxqhved.CareerAssessment => 'CareerAssessment',
      _ilv7x5p9.CareerTrackInfo => 'CareerTrackInfo',
      _i2mq8mea.CategoryAssessment => 'CategoryAssessment',
      _i6k9xbru.ContributionView => 'ContributionView',
      _isx2v394.ContributorView => 'ContributorView',
      _ilysp8qi.CriterionView => 'CriterionView',
      _ifw7j3j6.FeedItem => 'FeedItem',
      _igi3ggh8.MatchResult => 'MatchResult',
      _i5kdbxnw.OpportunityView => 'OpportunityView',
      _isx5kdvo.PrepPlan => 'PrepPlan',
      _ids39x4u.ProfileView => 'ProfileView',
      _ilplxfsw.ProjectDetail => 'ProjectDetail',
      _ig3br35i.TeammateSuggestion => 'TeammateSuggestion',
      _ipjpqdff.VacancyView => 'VacancyView',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'campussphere.',
        '',
      );
    }

    switch (data) {
      case _i2bp8qun.ApplicationStatus():
        return 'ApplicationStatus';
      case _ie2in7tm.CampusException():
        return 'CampusException';
      case _iysys56i.CollaborationApplication():
        return 'CollaborationApplication';
      case _i2ue7zw9.EvidenceSource():
        return 'EvidenceSource';
      case _i8ku4jdr.Opportunity():
        return 'Opportunity';
      case _itdbh2xr.OpportunityType():
        return 'OpportunityType';
      case _injyp6g3.PreparationTask():
        return 'PreparationTask';
      case _ifiazq2p.Project():
        return 'Project';
      case _ifg9w1by.ProjectBookmark():
        return 'ProjectBookmark';
      case _ibr7hw6j.ProjectComment():
        return 'ProjectComment';
      case _i7o84ukw.ProjectContribution():
        return 'ProjectContribution';
      case _i0kq18dw.ProjectLike():
        return 'ProjectLike';
      case _ipte9d19.ProjectStage():
        return 'ProjectStage';
      case _ig1dz44r.ProjectVacancy():
        return 'ProjectVacancy';
      case _ig68rw7y.RoadmapTask():
        return 'RoadmapTask';
      case _izwvxezl.SavedOpportunity():
        return 'SavedOpportunity';
      case _iovtxv26.StudentProfile():
        return 'StudentProfile';
      case _id6ff1sp.TrackingStatus():
        return 'TrackingStatus';
      case _ixmsapj4.VacancyStatus():
        return 'VacancyStatus';
      case _iakfndtv.ApplicationView():
        return 'ApplicationView';
      case _ijxqhved.CareerAssessment():
        return 'CareerAssessment';
      case _ilv7x5p9.CareerTrackInfo():
        return 'CareerTrackInfo';
      case _i2mq8mea.CategoryAssessment():
        return 'CategoryAssessment';
      case _i6k9xbru.ContributionView():
        return 'ContributionView';
      case _isx2v394.ContributorView():
        return 'ContributorView';
      case _ilysp8qi.CriterionView():
        return 'CriterionView';
      case _ifw7j3j6.FeedItem():
        return 'FeedItem';
      case _igi3ggh8.MatchResult():
        return 'MatchResult';
      case _i5kdbxnw.OpportunityView():
        return 'OpportunityView';
      case _isx5kdvo.PrepPlan():
        return 'PrepPlan';
      case _ids39x4u.ProfileView():
        return 'ProfileView';
      case _ilplxfsw.ProjectDetail():
        return 'ProjectDetail';
      case _ig3br35i.TeammateSuggestion():
        return 'TeammateSuggestion';
      case _ipjpqdff.VacancyView():
        return 'VacancyView';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'ApplicationStatus') {
      return deserialize<_i2bp8qun.ApplicationStatus>(data['data']);
    }
    if (dataClassName == 'CampusException') {
      return deserialize<_ie2in7tm.CampusException>(data['data']);
    }
    if (dataClassName == 'CollaborationApplication') {
      return deserialize<_iysys56i.CollaborationApplication>(data['data']);
    }
    if (dataClassName == 'EvidenceSource') {
      return deserialize<_i2ue7zw9.EvidenceSource>(data['data']);
    }
    if (dataClassName == 'Opportunity') {
      return deserialize<_i8ku4jdr.Opportunity>(data['data']);
    }
    if (dataClassName == 'OpportunityType') {
      return deserialize<_itdbh2xr.OpportunityType>(data['data']);
    }
    if (dataClassName == 'PreparationTask') {
      return deserialize<_injyp6g3.PreparationTask>(data['data']);
    }
    if (dataClassName == 'Project') {
      return deserialize<_ifiazq2p.Project>(data['data']);
    }
    if (dataClassName == 'ProjectBookmark') {
      return deserialize<_ifg9w1by.ProjectBookmark>(data['data']);
    }
    if (dataClassName == 'ProjectComment') {
      return deserialize<_ibr7hw6j.ProjectComment>(data['data']);
    }
    if (dataClassName == 'ProjectContribution') {
      return deserialize<_i7o84ukw.ProjectContribution>(data['data']);
    }
    if (dataClassName == 'ProjectLike') {
      return deserialize<_i0kq18dw.ProjectLike>(data['data']);
    }
    if (dataClassName == 'ProjectStage') {
      return deserialize<_ipte9d19.ProjectStage>(data['data']);
    }
    if (dataClassName == 'ProjectVacancy') {
      return deserialize<_ig1dz44r.ProjectVacancy>(data['data']);
    }
    if (dataClassName == 'RoadmapTask') {
      return deserialize<_ig68rw7y.RoadmapTask>(data['data']);
    }
    if (dataClassName == 'SavedOpportunity') {
      return deserialize<_izwvxezl.SavedOpportunity>(data['data']);
    }
    if (dataClassName == 'StudentProfile') {
      return deserialize<_iovtxv26.StudentProfile>(data['data']);
    }
    if (dataClassName == 'TrackingStatus') {
      return deserialize<_id6ff1sp.TrackingStatus>(data['data']);
    }
    if (dataClassName == 'VacancyStatus') {
      return deserialize<_ixmsapj4.VacancyStatus>(data['data']);
    }
    if (dataClassName == 'ApplicationView') {
      return deserialize<_iakfndtv.ApplicationView>(data['data']);
    }
    if (dataClassName == 'CareerAssessment') {
      return deserialize<_ijxqhved.CareerAssessment>(data['data']);
    }
    if (dataClassName == 'CareerTrackInfo') {
      return deserialize<_ilv7x5p9.CareerTrackInfo>(data['data']);
    }
    if (dataClassName == 'CategoryAssessment') {
      return deserialize<_i2mq8mea.CategoryAssessment>(data['data']);
    }
    if (dataClassName == 'ContributionView') {
      return deserialize<_i6k9xbru.ContributionView>(data['data']);
    }
    if (dataClassName == 'ContributorView') {
      return deserialize<_isx2v394.ContributorView>(data['data']);
    }
    if (dataClassName == 'CriterionView') {
      return deserialize<_ilysp8qi.CriterionView>(data['data']);
    }
    if (dataClassName == 'FeedItem') {
      return deserialize<_ifw7j3j6.FeedItem>(data['data']);
    }
    if (dataClassName == 'MatchResult') {
      return deserialize<_igi3ggh8.MatchResult>(data['data']);
    }
    if (dataClassName == 'OpportunityView') {
      return deserialize<_i5kdbxnw.OpportunityView>(data['data']);
    }
    if (dataClassName == 'PrepPlan') {
      return deserialize<_isx5kdvo.PrepPlan>(data['data']);
    }
    if (dataClassName == 'ProfileView') {
      return deserialize<_ids39x4u.ProfileView>(data['data']);
    }
    if (dataClassName == 'ProjectDetail') {
      return deserialize<_ilplxfsw.ProjectDetail>(data['data']);
    }
    if (dataClassName == 'TeammateSuggestion') {
      return deserialize<_ig3br35i.TeammateSuggestion>(data['data']);
    }
    if (dataClassName == 'VacancyView') {
      return deserialize<_ipjpqdff.VacancyView>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _iaic.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _iacc.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('campussphere', this);
    _iacc.Protocol().registerHostProtocol('campussphere', this);
  }

  @override
  String getModuleName() => 'campussphere';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
