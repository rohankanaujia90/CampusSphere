import 'package:campussphere_client/campussphere_client.dart';
import 'package:flutter/material.dart';

import '../client.dart';
import '../state/app_state.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'create_project_screen.dart';
import 'project_detail_screen.dart';

/// TeamUp: open roles, the student's applications, and applications to
/// their own projects.
class TeamUpScreen extends StatelessWidget {
  const TeamUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('TeamUp'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Open roles'),
              Tab(text: 'My applications'),
              Tab(text: 'My projects'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [_OpenRoles(), _MyApplications(), _Incoming()],
        ),
      ),
    );
  }
}

class _OpenRoles extends StatefulWidget {
  const _OpenRoles();

  @override
  State<_OpenRoles> createState() => _OpenRolesState();
}

class _OpenRolesState extends State<_OpenRoles> {
  String? _skill;

  @override
  Widget build(BuildContext context) {
    final mySkills = appState.profile.value?.skills ?? const <String>[];
    return Column(
      children: [
        SizedBox(
          height: 52,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 6),
                child: ChoiceChip(
                  label: const Text('Best match'),
                  selected: _skill == null,
                  onSelected: (_) => setState(() => _skill = null),
                ),
              ),
              for (final s in mySkills)
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: ChoiceChip(
                    label: Text(s),
                    selected: _skill == s,
                    onSelected: (_) => setState(() => _skill = s),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: AsyncView<List<VacancyView>>(
            key: ValueKey(_skill),
            load: () => client.teamUp.openRoles(_skill),
            reloadOn: appState.revision,
            builder: (context, roles, reload) {
              if (roles.isEmpty) {
                return const EmptyState(
                  icon: Icons.work_off_outlined,
                  title: 'No open roles',
                  message: 'Try another skill filter.',
                );
              }
              return RefreshIndicator(
                onRefresh: () async => reload(),
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                  itemCount: roles.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, i) => VacancyCard(
                    view: roles[i],
                    onChanged: reload,
                    onOpenProject: () async {
                      await Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => ProjectDetailScreen(
                            projectId: roles[i].vacancy.projectId,
                          ),
                        ),
                      );
                      reload();
                    },
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _MyApplications extends StatelessWidget {
  const _MyApplications();

  @override
  Widget build(BuildContext context) {
    return AsyncView<List<ApplicationView>>(
      load: client.teamUp.myApplications,
      reloadOn: appState.revision,
      builder: (context, apps, reload) {
        if (apps.isEmpty) {
          return const EmptyState(
            icon: Icons.send_outlined,
            title: 'No applications yet',
            message: 'Apply to an open role and track its status here.',
          );
        }
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: apps.length,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (context, i) => _ApplicationCard(
            view: apps[i],
            asOwner: false,
            onChanged: () {
              reload();
              appState.bump();
            },
          ),
        );
      },
    );
  }
}

class _Incoming extends StatelessWidget {
  const _Incoming();

  @override
  Widget build(BuildContext context) {
    return AsyncView<List<ApplicationView>>(
      load: client.teamUp.incomingApplications,
      reloadOn: appState.revision,
      builder: (context, apps, reload) {
        final publish = FilledButton.icon(
          onPressed: () async {
            final created = await Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const CreateProjectScreen()),
            );
            if (created == true) appState.bump();
          },
          icon: const Icon(Icons.add_rounded),
          label: const Text('Publish a project'),
        );
        if (apps.isEmpty) {
          return EmptyState(
            icon: Icons.inbox_outlined,
            title: 'No applications to review',
            message:
                'Publish a project with open roles. Applications from other '
                'students appear here for you to accept or decline.',
            action: publish,
          );
        }
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Align(alignment: Alignment.centerLeft, child: publish),
            const SizedBox(height: 12),
            for (final a in apps)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _ApplicationCard(
                  view: a,
                  asOwner: true,
                  onChanged: () {
                    reload();
                    appState.bump();
                  },
                ),
              ),
          ],
        );
      },
    );
  }
}

class _ApplicationCard extends StatefulWidget {
  const _ApplicationCard({
    required this.view,
    required this.asOwner,
    required this.onChanged,
  });

  final ApplicationView view;
  final bool asOwner;
  final VoidCallback onChanged;

  @override
  State<_ApplicationCard> createState() => _ApplicationCardState();
}

class _ApplicationCardState extends State<_ApplicationCard> {
  bool _busy = false;

  Future<void> _decide(bool accept) async {
    setState(() => _busy = true);
    final id = widget.view.application.id!;
    try {
      if (widget.asOwner) {
        await client.teamUp.decide(id, accept);
      } else {
        await client.teamUp.simulateSampleOwnerDecision(id, accept);
      }
      if (mounted) {
        showMessage(
          context,
          accept
              ? 'Accepted! The contribution now appears on the profile.'
              : 'Application declined',
        );
      }
      widget.onChanged();
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final v = widget.view;
    final a = v.application;
    final scheme = Theme.of(context).colorScheme;
    final pending = a.status == ApplicationStatus.pending;
    final canSimulate = !widget.asOwner && pending && v.projectIsSample;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    widget.asOwner
                        ? '${v.applicantName} → ${v.vacancyRole}'
                        : v.vacancyRole,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                    ),
                  ),
                ),
                _StatusTag(a.status),
              ],
            ),
            const SizedBox(height: 2),
            Row(
              children: [
                Flexible(
                  child: Text(
                    widget.asOwner
                        ? '${v.projectTitle} · ${yearLabel(v.applicantYear)}'
                        : v.projectTitle,
                    style: TextStyle(color: scheme.onSurfaceVariant),
                  ),
                ),
                if (v.projectIsSample) ...[
                  const SizedBox(width: 6),
                  const SampleBadge(),
                ],
              ],
            ),
            const SizedBox(height: 10),
            Text('"${a.message}"'),
            if (widget.asOwner) ...[
              const SizedBox(height: 10),
              SkillWrap(v.applicantSkills, highlight: v.match.matchedSkills),
              const SizedBox(height: 8),
              Row(children: [MatchPill(v.match)]),
            ],
            if (a.portfolioUrl != null) ...[
              const SizedBox(height: 6),
              TextButton.icon(
                style: TextButton.styleFrom(padding: EdgeInsets.zero),
                onPressed: () => openLink(context, a.portfolioUrl!),
                icon: const Icon(Icons.link_rounded, size: 18),
                label: Text(a.portfolioUrl!),
              ),
            ],
            if (widget.asOwner && pending) ...[
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton(
                    onPressed: _busy ? null : () => _decide(false),
                    child: const Text('Decline'),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: _busy ? null : () => _decide(true),
                    child: const Text('Accept'),
                  ),
                ],
              ),
            ],
            if (canSimulate) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF8E6),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Demo mode: this is a sample project with no real '
                      'owner. Play the owner to continue the walkthrough.',
                      style: TextStyle(fontSize: 13, color: Color(0xFF8A5A00)),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: _busy ? null : () => _decide(false),
                          child: const Text('Owner declines'),
                        ),
                        const SizedBox(width: 4),
                        FilledButton.tonal(
                          onPressed: _busy ? null : () => _decide(true),
                          child: const Text('Owner accepts'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StatusTag extends StatelessWidget {
  const _StatusTag(this.status);

  final ApplicationStatus status;

  @override
  Widget build(BuildContext context) => switch (status) {
    ApplicationStatus.pending => const Tag(
      'Pending',
      icon: Icons.hourglass_top_rounded,
      color: Color(0xFFFFF4D6),
      textColor: Color(0xFF8A5A00),
    ),
    ApplicationStatus.accepted => const Tag(
      'Accepted',
      icon: Icons.check_circle_rounded,
      color: Color(0xFFDCFCE7),
      textColor: Color(0xFF166534),
    ),
    ApplicationStatus.rejected => const Tag(
      'Not selected',
      color: Color(0xFFF1F5F9),
      textColor: Color(0xFF475569),
    ),
  };
}
