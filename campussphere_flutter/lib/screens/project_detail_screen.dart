import 'package:campussphere_client/campussphere_client.dart';
import 'package:flutter/material.dart';

import '../client.dart';
import '../theme.dart';
import '../widgets/apply_sheet.dart';
import '../widgets/common.dart';
import 'profile_screen.dart';

class ProjectDetailScreen extends StatelessWidget {
  const ProjectDetailScreen({
    super.key,
    required this.projectId,
    this.scrollToRoles = false,
  });

  final int projectId;
  final bool scrollToRoles;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AsyncView<ProjectDetail>(
        load: () => client.project.detail(projectId),
        builder: (context, d, reload) => _DetailBody(
          detail: d,
          reload: reload,
          scrollToRoles: scrollToRoles,
        ),
      ),
    );
  }
}

class _DetailBody extends StatefulWidget {
  const _DetailBody({
    required this.detail,
    required this.reload,
    required this.scrollToRoles,
  });

  final ProjectDetail detail;
  final VoidCallback reload;
  final bool scrollToRoles;

  @override
  State<_DetailBody> createState() => _DetailBodyState();
}

class _DetailBodyState extends State<_DetailBody> {
  final _rolesKey = GlobalKey();
  final _comment = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.scrollToRoles) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final ctx = _rolesKey.currentContext;
        if (ctx != null) {
          Scrollable.ensureVisible(ctx, duration: Durations.medium2);
        }
      });
    }
  }

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  Future<void> _post() async {
    final text = _comment.text.trim();
    if (text.isEmpty) return;
    try {
      await client.project.addComment(widget.detail.project.id!, text);
      _comment.clear();
      widget.reload();
    } catch (e) {
      if (mounted) showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.detail;
    final p = d.project;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 200,
          pinned: true,
          foregroundColor: Colors.white,
          backgroundColor: coverFor(p.coverStyle).first,
          flexibleSpace: FlexibleSpaceBar(
            title: Text(
              p.title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 18,
              ),
            ),
            background: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: coverFor(p.coverStyle)),
              ),
              child: Align(
                alignment: const Alignment(0.8, -0.2),
                child: Icon(
                  categoryIcon(p.category),
                  size: 120,
                  color: Colors.white.withValues(alpha: 0.2),
                ),
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
          sliver: SliverList.list(
            children: [
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  Tag(stageLabel(p.stage)),
                  Tag(p.category, icon: categoryIcon(p.category)),
                  if (p.isSample) const SampleBadge(),
                ],
              ),
              const SizedBox(height: 12),
              Text(p.tagline, style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              Text(p.description),
              const SizedBox(height: 12),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: CircleAvatar(child: Text(d.owner.fullName[0])),
                title: Text(d.owner.fullName),
                subtitle: Text(
                  '${d.owner.department} · ${yearLabel(d.owner.year)}',
                ),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ProfileScreen(profileId: d.owner.id),
                  ),
                ),
              ),
              Row(
                children: [
                  if (p.repoUrl != null)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: OutlinedButton.icon(
                        onPressed: () => openLink(context, p.repoUrl!),
                        icon: const Icon(Icons.code_rounded),
                        label: const Text('Code'),
                      ),
                    ),
                  if (p.demoUrl != null)
                    OutlinedButton.icon(
                      onPressed: () => openLink(context, p.demoUrl!),
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: const Text('Live demo'),
                    ),
                ],
              ),
              const SectionTitle('Project DNA'),
              _DnaCard(project: p),
              SectionTitle('Open roles', key: _rolesKey),
              if (d.vacancies.isEmpty)
                Text(
                  'No roles listed right now.',
                  style: TextStyle(color: scheme.onSurfaceVariant),
                ),
              for (final v in d.vacancies)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: VacancyCard(
                    view: v,
                    showProject: false,
                    onChanged: widget.reload,
                  ),
                ),
              if (d.team.isNotEmpty) ...[
                const SectionTitle('Team contributors'),
                for (final m in d.team)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      child: Text(m.name.isEmpty ? '?' : m.name[0]),
                    ),
                    title: Text(m.name),
                    subtitle: Text(
                      m.summary == null ? m.role : '${m.role} · ${m.summary}',
                    ),
                    trailing:
                        d.isOwner && m.summary != null && !m.summaryConfirmed
                        ? TextButton(
                            onPressed: () async {
                              try {
                                await client.teamUp.confirmContribution(
                                  m.contributionId,
                                );
                                widget.reload();
                              } catch (e) {
                                if (context.mounted) showError(context, e);
                              }
                            },
                            child: const Text('Confirm'),
                          )
                        : const SourceBadge(EvidenceSource.verified),
                  ),
              ],
              if (d.relatedProjects.isNotEmpty) ...[
                const SectionTitle('Possible collaborations'),
                Text(
                  'These projects share technologies with this one. Their '
                  'creators might want to compare notes.',
                  style: TextStyle(
                    color: scheme.onSurfaceVariant,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 8),
                for (final r in d.relatedProjects)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      backgroundColor: coverFor(r.project.coverStyle).first,
                      foregroundColor: Colors.white,
                      child: Icon(categoryIcon(r.project.category), size: 20),
                    ),
                    title: Text(r.project.title),
                    subtitle: Text(r.project.techStack.join(' · ')),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) =>
                            ProjectDetailScreen(projectId: r.project.id!),
                      ),
                    ),
                  ),
              ],
              SectionTitle('Comments (${d.comments.length})'),
              TextField(
                controller: _comment,
                decoration: InputDecoration(
                  hintText: 'Ask a question or give feedback',
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.send_rounded),
                    onPressed: _post,
                  ),
                ),
                onSubmitted: (_) => _post(),
              ),
              const SizedBox(height: 8),
              for (final c in d.comments)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    radius: 16,
                    child: Text(c.authorName[0]),
                  ),
                  title: Text(
                    c.authorName,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13.5,
                    ),
                  ),
                  subtitle: Text(c.text),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DnaCard extends StatelessWidget {
  const _DnaCard({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final p = project;
    Widget row(IconData icon, String label, Widget value) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 10),
          SizedBox(
            width: 108,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(child: value),
        ],
      ),
    );
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            row(Icons.layers_rounded, 'Technologies', SkillWrap(p.techStack)),
            row(Icons.flag_rounded, 'Stage', Text(stageLabel(p.stage))),
            row(Icons.group_rounded, 'Team', Text('${p.teamSize} people')),
            row(
              Icons.checklist_rounded,
              'Skills needed',
              SkillWrap(
                p.requiredSkills,
                highlight: overlapWithMe(p.requiredSkills),
              ),
            ),
            row(
              Icons.schedule_rounded,
              'Commitment',
              Text('${p.weeklyCommitmentHours} hours per week'),
            ),
            row(
              Icons.handyman_rounded,
              'Contributions',
              Text(p.contributionTypes.join(', ')),
            ),
          ],
        ),
      ),
    );
  }
}

/// A role card used in project pages and TeamUp.
class VacancyCard extends StatelessWidget {
  const VacancyCard({
    super.key,
    required this.view,
    required this.onChanged,
    this.showProject = true,
    this.onOpenProject,
  });

  final VacancyView view;
  final VoidCallback onChanged;
  final bool showProject;
  final VoidCallback? onOpenProject;

  @override
  Widget build(BuildContext context) {
    final v = view.vacancy;
    final scheme = Theme.of(context).colorScheme;
    final status = view.myApplicationStatus;

    Widget action;
    if (view.isMine) {
      action = Tag('Your project · ${view.applicantCount} applied');
    } else if (status != null) {
      action = Tag(
        switch (status) {
          ApplicationStatus.pending => 'Applied · pending',
          ApplicationStatus.accepted => 'Accepted',
          ApplicationStatus.rejected => 'Not selected',
        },
        icon: status == ApplicationStatus.accepted
            ? Icons.check_circle_rounded
            : Icons.hourglass_top_rounded,
      );
    } else if (v.status != VacancyStatus.open) {
      action = Tag(v.status == VacancyStatus.filled ? 'Filled' : 'Closed');
    } else {
      action = FilledButton(
        onPressed: () async {
          if (await showApplySheet(context, view)) {
            onChanged();
            if (context.mounted) {
              showMessage(context, 'Application sent to ${view.ownerName}');
            }
          }
        },
        child: const Text('Apply'),
      );
    }

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onOpenProject,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      v.role,
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  if (!view.isMine) MatchPill(view.match),
                ],
              ),
              if (showProject) ...[
                const SizedBox(height: 2),
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        '${view.projectTitle} · ${view.ownerName}',
                        style: TextStyle(color: scheme.onSurfaceVariant),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (view.projectIsSample) ...[
                      const SizedBox(width: 6),
                      const SampleBadge(),
                    ],
                  ],
                ),
              ],
              const SizedBox(height: 8),
              Text(v.responsibilities),
              const SizedBox(height: 10),
              SkillWrap(
                [...v.requiredSkills, ...v.niceToHaveSkills],
                highlight: view.match.matchedSkills,
              ),
              const SizedBox(height: 8),
              Text(
                '${v.hoursPerWeek} h/week · ${v.durationWeeks} weeks'
                '${v.openToLearners ? ' · learners welcome' : ''}',
                style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 13),
              ),
              if (!view.isMine && view.match.reasons.isNotEmpty) ...[
                const SizedBox(height: 8),
                ReasonList(view.match.reasons),
              ],
              const SizedBox(height: 8),
              Align(alignment: Alignment.centerRight, child: action),
            ],
          ),
        ),
      ),
    );
  }
}
