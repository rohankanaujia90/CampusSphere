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
import '../preparation_task.dart' as _iwsim2dj;
import '../views/opportunity_view.dart' as _i5eg58sp;
import '../views/teammate_suggestion.dart' as _ioprmj09;

/// A saved opportunity with its Deadline Intelligence plan.
abstract class PrepPlan
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PrepPlan._({
    required this.view,
    required this.tasks,
    this.nextTask,
    this.nextTaskReason,
    required this.overdueCount,
    required this.completedCount,
    required this.teammates,
  });

  factory PrepPlan({
    required _i5eg58sp.OpportunityView view,
    required List<_iwsim2dj.PreparationTask> tasks,
    _iwsim2dj.PreparationTask? nextTask,
    String? nextTaskReason,
    required int overdueCount,
    required int completedCount,
    required List<_ioprmj09.TeammateSuggestion> teammates,
  }) = _PrepPlanImpl;

  factory PrepPlan.fromJson(Map<String, dynamic> jsonSerialization) {
    return PrepPlan(
      view: _i032x98e.Protocol().deserialize<_i5eg58sp.OpportunityView>(
        jsonSerialization['view'],
      ),
      tasks: _i032x98e.Protocol().deserialize<List<_iwsim2dj.PreparationTask>>(
        jsonSerialization['tasks'],
      ),
      nextTask: jsonSerialization['nextTask'] == null
          ? null
          : _i032x98e.Protocol().deserialize<_iwsim2dj.PreparationTask>(
              jsonSerialization['nextTask'],
            ),
      nextTaskReason: jsonSerialization['nextTaskReason'] as String?,
      overdueCount: jsonSerialization['overdueCount'] as int,
      completedCount: jsonSerialization['completedCount'] as int,
      teammates: _i032x98e.Protocol()
          .deserialize<List<_ioprmj09.TeammateSuggestion>>(
            jsonSerialization['teammates'],
          ),
    );
  }

  _i5eg58sp.OpportunityView view;

  List<_iwsim2dj.PreparationTask> tasks;

  _iwsim2dj.PreparationTask? nextTask;

  /// Why [nextTask] is the priority right now.
  String? nextTaskReason;

  int overdueCount;

  int completedCount;

  List<_ioprmj09.TeammateSuggestion> teammates;

  /// Returns a shallow copy of this [PrepPlan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PrepPlan copyWith({
    _i5eg58sp.OpportunityView? view,
    List<_iwsim2dj.PreparationTask>? tasks,
    _iwsim2dj.PreparationTask? nextTask,
    String? nextTaskReason,
    int? overdueCount,
    int? completedCount,
    List<_ioprmj09.TeammateSuggestion>? teammates,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PrepPlan',
      'view': view.toJson(),
      'tasks': tasks.toJson(valueToJson: (v) => v.toJson()),
      if (nextTask != null) 'nextTask': nextTask?.toJson(),
      if (nextTaskReason != null) 'nextTaskReason': nextTaskReason,
      'overdueCount': overdueCount,
      'completedCount': completedCount,
      'teammates': teammates.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PrepPlan',
      'view': view.toJsonForProtocol(),
      'tasks': tasks.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (nextTask != null) 'nextTask': nextTask?.toJsonForProtocol(),
      if (nextTaskReason != null) 'nextTaskReason': nextTaskReason,
      'overdueCount': overdueCount,
      'completedCount': completedCount,
      'teammates': teammates.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PrepPlanImpl extends PrepPlan {
  _PrepPlanImpl({
    required _i5eg58sp.OpportunityView view,
    required List<_iwsim2dj.PreparationTask> tasks,
    _iwsim2dj.PreparationTask? nextTask,
    String? nextTaskReason,
    required int overdueCount,
    required int completedCount,
    required List<_ioprmj09.TeammateSuggestion> teammates,
  }) : super._(
         view: view,
         tasks: tasks,
         nextTask: nextTask,
         nextTaskReason: nextTaskReason,
         overdueCount: overdueCount,
         completedCount: completedCount,
         teammates: teammates,
       );

  /// Returns a shallow copy of this [PrepPlan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PrepPlan copyWith({
    _i5eg58sp.OpportunityView? view,
    List<_iwsim2dj.PreparationTask>? tasks,
    Object? nextTask = _Undefined,
    Object? nextTaskReason = _Undefined,
    int? overdueCount,
    int? completedCount,
    List<_ioprmj09.TeammateSuggestion>? teammates,
  }) {
    return PrepPlan(
      view: view ?? this.view.copyWith(),
      tasks: tasks ?? this.tasks.map((e0) => e0.copyWith()).toList(),
      nextTask: nextTask is _iwsim2dj.PreparationTask?
          ? nextTask
          : this.nextTask?.copyWith(),
      nextTaskReason: nextTaskReason is String?
          ? nextTaskReason
          : this.nextTaskReason,
      overdueCount: overdueCount ?? this.overdueCount,
      completedCount: completedCount ?? this.completedCount,
      teammates:
          teammates ?? this.teammates.map((e0) => e0.copyWith()).toList(),
    );
  }
}
