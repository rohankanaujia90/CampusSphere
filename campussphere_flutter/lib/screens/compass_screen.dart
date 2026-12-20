import 'package:campussphere_client/campussphere_client.dart';
import 'package:flutter/material.dart';

import '../client.dart';
import '../state/app_state.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'home_shell.dart';
import 'project_detail_screen.dart';

typedef _CompassData = (CareerAssessment?, List<RoadmapTask>);

/// CareerCompass: rubric progress, evidence and a day-by-day roadmap.
class CompassScreen extends StatelessWidget {
  const CompassScreen({super.key});

  Future<_CompassData> _load() async {
    final assessment = await client.career.assessment();
    final roadmap = await client.career.roadmap();
    return (assessment, roadmap);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CareerCompass')),
      body: AsyncView<_CompassData>(
        load: _load,
        reloadOn: appState.revision,
        builder: (context, data, reload) {
          final (assessment, roadmap) = data;
          if (assessment == null) return const _ChooseGoal();
          return _CompassBody(
            assessment: assessment,
            roadmap: roadmap,
            reload: reload,
          );
        },
      ),
    );
  }
}

class _ChooseGoal extends StatelessWidget {
  const _ChooseGoal();

  @override
  Widget build(BuildContext context) {
    return AsyncView<List<CareerTrackInfo>>(
      load: client.profile.careerTracks,
      builder: (context, tracks, _) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Pick a career goal to get a skill-gap assessment and a '
            'personal roadmap.',
          ),
          const SizedBox(height: 12),
          for (final t in tracks)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.all(14),
                  title: Text(
                    t.title,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(t.description),
                  ),
                  trailing: const Icon(Icons.arrow_forward_rounded),
                  onTap: () => _setGoal(context, t.key),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

Future<void> _setGoal(BuildContext context, String key) async {
  try {
    await client.career.setGoal(key);
    await appState.loadProfile();
    appState.bump();
  } catch (e) {
    if (context.mounted) showError(context, e);
  }
}

class _CompassBody extends StatelessWidget {
  const _CompassBody({
    required this.assessment,
    required this.roadmap,
    required this.reload,
  });

  final CareerAssessment assessment;
  final List<RoadmapTask> roadmap;
  final VoidCallback reload;

  Set<String> get _unmet => {
    for (final c in assessment.categories)
      for (final k in c.criteria)
        if (!k.met) k.key,
  };

  Future<void> _toggle(BuildContext context, RoadmapTask t, bool done) async {
    try {
      await client.career.setTaskDone(t.id!, done);
      reload();
    } catch (e) {
      if (context.mounted) showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final a = assessment;
    final scheme = Theme.of(context).colorScheme;
    final days = <int, List<RoadmapTask>>{};
    for (final t in roadmap) {
      (days[t.dayIndex] ??= []).add(t);
    }
    final next = a.nextTask;

    return RefreshIndicator(
      onRefresh: () async => reload(),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
        children: [
          _ProgressHeader(assessment: a),
          if (next != null) ...[
            const SizedBox(height: 14),
            Card(
              color: scheme.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.flag_rounded, color: scheme.primary),
                        const SizedBox(width: 6),
                        Text(
                          'Next up',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            color: scheme.primary,
                          ),
                        ),
                        const Spacer(),
                        Text('${next.estimatedMinutes} min'),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      next.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(next.detail),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        if (next.kind == 'build')
                          TextButton(
                            onPressed: () =>
                                HomeShell.goTo(context, HomeShell.teamUpTab),
                            child: const Text('Find a role'),
                          ),
                        FilledButton(
                          onPressed: () => _toggle(context, next, true),
                          child: const Text('Mark done'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
          if (a.practiceProjects.isNotEmpty) ...[
            const SectionTitle('Practice on real projects'),
            Text(
              a.gapSkills.isEmpty
                  ? 'Projects with open roles relevant to your goal.'
                  : 'Open roles where you can build: '
                        '${a.gapSkills.take(4).join(', ')}.',
              style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 13),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 150,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: a.practiceProjects.length,
                separatorBuilder: (_, _) => const SizedBox(width: 10),
                itemBuilder: (context, i) =>
                    _PracticeCard(item: a.practiceProjects[i]),
              ),
            ),
          ],
          const SectionTitle('Skill areas'),
          for (final c in a.categories) _CategoryTile(category: c),
          SectionTitle(
            'Your roadmap',
            trailing: TextButton.icon(
              onPressed: () async {
                try {
                  await client.career.regenerateRoadmap();
                  reload();
                } catch (e) {
                  if (context.mounted) showError(context, e);
                }
              },
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Replan'),
            ),
          ),
          if (roadmap.isEmpty) const Text('Every criterion is met. Nice work!'),
          for (final entry in days.entries) ...[
            Padding(
              padding: const EdgeInsets.only(top: 6, bottom: 4),
              child: Text(
                entry.key == 0 ? 'Day 1 · today' : 'Day ${entry.key + 1}',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: scheme.primary,
                ),
              ),
            ),
            for (final t in entry.value)
              _RoadmapTile(
                task: t,
                alreadyMet: !t.completed && !_unmet.contains(t.criterionKey),
                onChanged: (v) => _toggle(context, t, v),
              ),
          ],
        ],
      ),
    );
  }
}

class _ProgressHeader extends StatelessWidget {
  const _ProgressHeader({required this.assessment});

  final CareerAssessment assessment;

  @override
  Widget build(BuildContext context) {
    final a = assessment;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SizedBox(
                  width: 84,
                  height: 84,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      CircularProgressIndicator(
                        value: a.overallProgress / 100,
                        strokeWidth: 9,
                        strokeCap: StrokeCap.round,
                        backgroundColor: Theme.of(
                          context,
                        ).colorScheme.surfaceContainerHighest,
                      ),
                      Center(
                        child: Text(
                          '${a.overallProgress}%',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        a.trackTitle,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 17,
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Text('of the roadmap rubric met'),
                      const SizedBox(height: 4),
                      InkWell(
                        onTap: () => _changeGoal(context),
                        child: Text(
                          'Change goal',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                _CountChip(EvidenceSource.verified, a.verifiedCount),
                _CountChip(EvidenceSource.selfReported, a.selfReportedCount),
                _CountChip(EvidenceSource.inferred, a.inferredCount),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              a.disclaimer,
              style: TextStyle(
                fontSize: 12,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _changeGoal(BuildContext context) async {
    final tracks = await client.profile.careerTracks();
    if (!context.mounted) return;
    final key = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) => ListView(
        shrinkWrap: true,
        children: [
          for (final t in tracks)
            ListTile(
              title: Text(t.title),
              subtitle: Text(t.description),
              selected: t.key == assessment.trackKey,
              onTap: () => Navigator.pop(context, t.key),
            ),
        ],
      ),
    );
    if (key != null && key != assessment.trackKey && context.mounted) {
      await _setGoal(context, key);
    }
  }
}

class _CountChip extends StatelessWidget {
  const _CountChip(this.source, this.count);

  final EvidenceSource source;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SourceBadge(source),
        const SizedBox(width: 4),
        Text('×$count', style: const TextStyle(fontWeight: FontWeight.w700)),
      ],
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({required this.category});

  final CategoryAssessment category;

  @override
  Widget build(BuildContext context) {
    final c = category;
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: ExpansionTile(
          shape: const Border(),
          title: Text(
            c.title,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Row(
              children: [
                Expanded(
                  child: LinearProgressIndicator(
                    value: c.progress / 100,
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                const SizedBox(width: 10),
                Text('${c.progress}%'),
              ],
            ),
          ),
          children: [
            for (final k in c.criteria)
              ListTile(
                dense: true,
                leading: Icon(
                  k.met
                      ? Icons.check_circle_rounded
                      : Icons.radio_button_unchecked_rounded,
                  color: k.met ? const Color(0xFF16A34A) : scheme.outline,
                ),
                title: Text(k.label),
                subtitle: k.evidence == null ? null : Text(k.evidence!),
                trailing: k.source == null ? null : SourceBadge(k.source!),
              ),
          ],
        ),
      ),
    );
  }
}

class _RoadmapTile extends StatelessWidget {
  const _RoadmapTile({
    required this.task,
    required this.alreadyMet,
    required this.onChanged,
  });

  final RoadmapTask task;
  final bool alreadyMet;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final t = task;
    return CheckboxListTile(
      contentPadding: EdgeInsets.zero,
      value: t.completed,
      onChanged: (v) => onChanged(v ?? false),
      controlAffinity: ListTileControlAffinity.leading,
      title: Text(
        t.title,
        style: TextStyle(
          decoration: t.completed ? TextDecoration.lineThrough : null,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        alreadyMet
            ? 'Already met by other evidence · ${t.estimatedMinutes} min'
            : '${t.kind == 'build' ? 'Build · ' : ''}${t.estimatedMinutes} min',
      ),
    );
  }
}

class _PracticeCard extends StatelessWidget {
  const _PracticeCard({required this.item});

  final FeedItem item;

  @override
  Widget build(BuildContext context) {
    final p = item.project;
    return SizedBox(
      width: 230,
      child: Material(
        borderRadius: BorderRadius.circular(18),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) =>
                  ProjectDetailScreen(projectId: p.id!, scrollToRoles: true),
            ),
          ),
          child: Ink(
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: coverFor(p.coverStyle)),
            ),
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(categoryIcon(p.category), color: Colors.white),
                    const Spacer(),
                    MatchPill(item.match, onDark: true),
                  ],
                ),
                const Spacer(),
                Text(
                  p.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${item.openRoleCount} open role'
                  '${item.openRoleCount == 1 ? '' : 's'} · '
                  '${p.techStack.take(2).join(', ')}',
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
