/// CareerCompass assessment: scores a student against a track's rubric and
/// builds a roadmap for the criteria they have not met yet.
library;

import '../generated/protocol.dart';
import 'career_catalog.dart';
import 'matching.dart';

const assessmentDisclaimer =
    'Progress is measured against the explicit criteria below, not a '
    'prediction of getting hired. Verified evidence comes from project '
    'owners; self-reported and inferred items are not checked.';

/// A contribution together with the project it belongs to.
class ContributionEvidence {
  ContributionEvidence(this.contribution, this.projectTitle, this.isSample);

  final ProjectContribution contribution;
  final String projectTitle;
  final bool isSample;

  String describe() {
    final who = isSample ? 'sample project, demo owner' : 'owner-confirmed';
    return 'Accepted as ${contribution.role} on $projectTitle ($who)';
  }
}

String? _linkFor(StudentProfile p, LinkSignal signal) {
  if (!p.linksConsent) return null;
  final url = switch (signal) {
    LinkSignal.github => p.githubUrl,
    LinkSignal.leetcode => p.leetcodeUrl ?? p.codechefUrl,
    LinkSignal.codechef => p.codechefUrl ?? p.leetcodeUrl,
    LinkSignal.linkedin => p.linkedinUrl,
  };
  return (url == null || url.trim().isEmpty) ? null : url;
}

String _linkName(LinkSignal s) => switch (s) {
  LinkSignal.github => 'GitHub',
  LinkSignal.leetcode => 'Coding-platform',
  LinkSignal.codechef => 'Coding-platform',
  LinkSignal.linkedin => 'LinkedIn',
};

/// Evaluates one criterion, preferring the strongest available evidence:
/// verified, then self-reported, then inferred.
CriterionView evaluate(
  Criterion c,
  StudentProfile profile,
  List<ContributionEvidence> contributions,
  List<RoadmapTask> completedTasks,
) {
  CriterionView result(EvidenceSource source, String evidence) => CriterionView(
    key: c.key,
    label: c.label,
    weight: c.weight,
    met: true,
    source: source,
    evidence: evidence,
  );

  for (final e in contributions) {
    if (c.needsContribution ||
        (c.skills.isNotEmpty &&
            overlap(c.skills, e.contribution.skills).isNotEmpty)) {
      return result(EvidenceSource.verified, e.describe());
    }
  }
  if (!c.needsContribution) {
    final listed = overlap(c.skills, profile.skills);
    if (listed.isNotEmpty) {
      return result(EvidenceSource.selfReported, 'You listed ${listed.first}');
    }
    for (final t in completedTasks) {
      if (t.criterionKey == c.key) {
        return result(EvidenceSource.selfReported, 'Completed: ${t.title}');
      }
    }
    if (c.linkSignal != null && _linkFor(profile, c.linkSignal!) != null) {
      return result(
        EvidenceSource.inferred,
        '${_linkName(c.linkSignal!)} profile linked (not verified)',
      );
    }
  }
  return CriterionView(
    key: c.key,
    label: c.label,
    weight: c.weight,
    met: false,
  );
}

class AssessmentCore {
  AssessmentCore(this.track, this.categories);

  final CareerTrack track;
  final List<CategoryAssessment> categories;

  int get overallProgress {
    var total = 0, met = 0;
    for (final cat in categories) {
      for (final c in cat.criteria) {
        total += c.weight;
        if (c.met) met += c.weight;
      }
    }
    return total == 0 ? 0 : (met * 100 / total).round();
  }

  int count(EvidenceSource s) => categories
      .expand((c) => c.criteria)
      .where((c) => c.met && c.source == s)
      .length;

  Set<String> get unmetKeys => {
    for (final cat in categories)
      for (final c in cat.criteria)
        if (!c.met) c.key,
  };

  /// The first suggested skill of each unmet criterion, in rubric order.
  List<String> get gapSkills {
    final out = <String>[];
    for (final c in track.criteria) {
      if (unmetKeys.contains(c.key) && c.skills.isNotEmpty) {
        if (!hasSkill(out, c.skills.first)) out.add(c.skills.first);
      }
    }
    return out;
  }
}

AssessmentCore assess(
  CareerTrack track,
  StudentProfile profile,
  List<ContributionEvidence> contributions,
  List<RoadmapTask> completedTasks,
) {
  final categories = <CategoryAssessment>[];
  for (final cat in track.categories) {
    final criteria = [
      for (final c in cat.criteria)
        evaluate(c, profile, contributions, completedTasks),
    ];
    final total = criteria.fold<int>(0, (s, c) => s + c.weight);
    final met = criteria
        .where((c) => c.met)
        .fold<int>(0, (s, c) => s + c.weight);
    categories.add(
      CategoryAssessment(
        key: cat.key,
        title: cat.title,
        progress: total == 0 ? 0 : (met * 100 / total).round(),
        criteria: criteria,
      ),
    );
  }
  return AssessmentCore(track, categories);
}

/// Builds roadmap tasks for the unmet criteria, packed into days according to
/// the student's weekly hours. Lower-progress categories come first, and
/// heavier criteria first within a category.
List<RoadmapTask> buildRoadmap(
  int profileId,
  StudentProfile profile,
  AssessmentCore core,
) {
  final dailyMinutes = (profile.weeklyHours * 60 / 7).round().clamp(30, 240);
  final order = [...core.track.categories]
    ..sort((a, b) {
      final pa = core.categories.firstWhere((c) => c.key == a.key).progress;
      final pb = core.categories.firstWhere((c) => c.key == b.key).progress;
      return pa.compareTo(pb);
    });

  final tasks = <RoadmapTask>[];
  var day = 0, usedToday = 0;
  for (final cat in order) {
    final pending =
        cat.criteria.where((c) => core.unmetKeys.contains(c.key)).toList()
          ..sort((a, b) => b.weight.compareTo(a.weight));
    for (final c in pending) {
      if (usedToday > 0 && usedToday + c.minutes > dailyMinutes) {
        day++;
        usedToday = 0;
      }
      tasks.add(
        RoadmapTask(
          profileId: profileId,
          trackKey: core.track.key,
          categoryKey: cat.key,
          criterionKey: c.key,
          title: c.task,
          detail: c.taskDetail,
          dayIndex: day,
          estimatedMinutes: c.minutes,
          kind: c.needsContribution ? 'build' : 'learn',
        ),
      );
      usedToday += c.minutes;
    }
  }
  return tasks;
}
