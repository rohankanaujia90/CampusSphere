/// Rule-based, explainable matching between students and roles, projects and
/// opportunities. Every score comes with the reasons behind it.
library;

import '../generated/protocol.dart';
import 'career_catalog.dart';

String _norm(String s) => s.trim().toLowerCase();

/// Case-insensitive intersection, keeping the spelling of [wanted].
List<String> overlap(Iterable<String> wanted, Iterable<String> have) {
  final haveSet = have.map(_norm).toSet();
  return [
    for (final w in wanted)
      if (haveSet.contains(_norm(w))) w,
  ];
}

List<String> missing(Iterable<String> wanted, Iterable<String> have) {
  final haveSet = have.map(_norm).toSet();
  return [
    for (final w in wanted)
      if (!haveSet.contains(_norm(w))) w,
  ];
}

bool hasSkill(Iterable<String> have, String skill) =>
    have.any((h) => _norm(h) == _norm(skill));

MatchResult matchVacancy(StudentProfile me, ProjectVacancy vacancy) {
  final matched = overlap(vacancy.requiredSkills, me.skills);
  final gaps = missing(vacancy.requiredSkills, me.skills);
  final niceMatched = overlap(vacancy.niceToHaveSkills, me.skills);
  final score = vacancy.requiredSkills.isEmpty
      ? 100
      : (matched.length * 100 / vacancy.requiredSkills.length).round();

  final reasons = <String>[];
  if (matched.isNotEmpty) {
    reasons.add('You listed ${matched.join(', ')}');
  }
  if (niceMatched.isNotEmpty) {
    reasons.add('Bonus: you also know ${niceMatched.join(', ')}');
  }
  if (me.weeklyHours >= vacancy.hoursPerWeek) {
    reasons.add('Fits your ${me.weeklyHours} h/week availability');
  } else {
    reasons.add(
      'Needs ${vacancy.hoursPerWeek} h/week, you have ${me.weeklyHours}',
    );
  }
  final track = trackByKey(me.careerGoal);
  if (track != null) {
    final relevant = overlap(
      [...vacancy.requiredSkills, ...vacancy.niceToHaveSkills],
      track.focusSkills,
    );
    if (relevant.isNotEmpty) {
      reasons.add('Builds ${relevant.join(', ')} for your ${track.title} goal');
    }
  }
  final isStretch = vacancy.openToLearners && score > 0 && score < 100;
  if (gaps.isNotEmpty) {
    reasons.add(
      isStretch
          ? 'Stretch role: a chance to learn ${gaps.join(', ')}'
          : 'Missing: ${gaps.join(', ')}',
    );
  }
  return MatchResult(
    score: score,
    matchedSkills: matched,
    missingSkills: gaps,
    reasons: reasons,
    isStretch: isStretch,
  );
}

/// Interest in a project: shared skills, the student's interests and how well
/// it serves their career goal.
MatchResult matchProject(StudentProfile me, Project project) {
  final wanted = {...project.techStack, ...project.requiredSkills}.toList();
  final matched = overlap(wanted, me.skills);
  final gaps = missing(project.requiredSkills, me.skills);
  final reasons = <String>[];
  var score = wanted.isEmpty ? 0 : (matched.length * 70 / wanted.length);

  if (matched.isNotEmpty) reasons.add('Uses ${matched.join(', ')}');
  if (hasSkill(me.interests, project.category)) {
    score += 20;
    reasons.add('Matches your interest in ${project.category}');
  }
  final track = trackByKey(me.careerGoal);
  if (track != null) {
    final relevant = overlap(wanted, track.focusSkills);
    if (relevant.isNotEmpty) {
      score += 10;
      reasons.add('Relevant to your ${track.title} goal');
    }
  }
  if (gaps.isNotEmpty && matched.isNotEmpty) {
    reasons.add('You could learn ${gaps.take(2).join(', ')} here');
  }
  return MatchResult(
    score: score.round().clamp(0, 100),
    matchedSkills: matched,
    missingSkills: gaps,
    reasons: reasons,
    isStretch: matched.isNotEmpty && gaps.isNotEmpty,
  );
}

MatchResult matchOpportunity(StudentProfile me, Opportunity opp) {
  final matched = overlap(opp.requiredSkills, me.skills);
  final gaps = missing(opp.requiredSkills, me.skills);
  final domainHits = overlap(opp.domains, [...me.interests, ...me.skills]);
  final reasons = <String>[];
  var score = opp.requiredSkills.isEmpty
      ? 50.0
      : matched.length * 60 / opp.requiredSkills.length;

  if (domainHits.isNotEmpty) {
    score += 25;
    reasons.add('In your areas: ${domainHits.join(', ')}');
  }
  if (matched.isNotEmpty) reasons.add('You have ${matched.join(', ')}');
  final track = trackByKey(me.careerGoal);
  if (track != null &&
      overlap([
        ...opp.requiredSkills,
        ...opp.domains,
      ], track.focusSkills).isNotEmpty) {
    score += 15;
    reasons.add('Supports your ${track.title} goal');
  }
  if (gaps.isNotEmpty) {
    reasons.add('Needs attention: ${gaps.join(', ')}');
  }
  if (opp.teamSizeMin > 1) {
    reasons.add('Team of ${opp.teamSizeMin}-${opp.teamSizeMax} required');
  }
  reasons.add('Check eligibility: ${opp.eligibility}');
  return MatchResult(
    score: score.round().clamp(0, 100),
    matchedSkills: matched,
    missingSkills: gaps,
    reasons: reasons,
    isStretch: false,
  );
}
