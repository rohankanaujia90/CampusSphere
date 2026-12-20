import 'package:campussphere_client/campussphere_client.dart';
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';
import '../state/app_state.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'onboarding_screen.dart';
import 'project_detail_screen.dart';

/// Evidence-based student profile. [profileId] null shows the signed-in
/// student's own profile (the Profile tab).
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, this.profileId});

  final int? profileId;

  Future<(ProfileView, List<FeedItem>)> _load() async {
    final view = await client.profile.view(profileId);
    final saved = view.isMe
        ? await client.project.bookmarks()
        : const <FeedItem>[];
    return (view, saved);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(profileId == null ? 'Profile' : 'Student'),
        actions: [
          if (profileId == null)
            PopupMenuButton<String>(
              onSelected: (v) => _menu(context, v),
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'edit', child: Text('Edit profile')),
                PopupMenuItem(value: 'signout', child: Text('Sign out')),
                PopupMenuItem(value: 'delete', child: Text('Delete my data')),
              ],
            ),
        ],
      ),
      body: AsyncView<(ProfileView, List<FeedItem>)>(
        load: _load,
        reloadOn: appState.revision,
        builder: (context, data, reload) =>
            _ProfileBody(view: data.$1, saved: data.$2, reload: reload),
      ),
    );
  }

  Future<void> _menu(BuildContext context, String action) async {
    switch (action) {
      case 'edit':
        await Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => OnboardingScreen(existing: appState.profile.value),
          ),
        );
      case 'signout':
        await client.auth.signOutDevice();
      case 'delete':
        final ok = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Delete your CampusSphere data?'),
            content: const Text(
              'This permanently removes your profile, projects, '
              'applications, roadmap and saved opportunities.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Delete'),
              ),
            ],
          ),
        );
        if (ok == true) {
          await client.profile.deleteMyData();
          appState.clear();
        }
    }
  }
}

class _ProfileBody extends StatelessWidget {
  const _ProfileBody({
    required this.view,
    required this.saved,
    required this.reload,
  });

  final ProfileView view;
  final List<FeedItem> saved;
  final VoidCallback reload;

  @override
  Widget build(BuildContext context) {
    final p = view.profile;
    final scheme = Theme.of(context).colorScheme;
    final links = [
      ('GitHub', p.githubUrl, Icons.code_rounded),
      ('LeetCode', p.leetcodeUrl, Icons.terminal_rounded),
      ('CodeChef', p.codechefUrl, Icons.restaurant_rounded),
      ('LinkedIn', p.linkedinUrl, Icons.work_outline_rounded),
    ].where((l) => l.$2 != null).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 34,
              backgroundColor: scheme.primary,
              foregroundColor: Colors.white,
              child: Text(
                p.fullName.isEmpty ? '?' : p.fullName[0],
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          p.fullName,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      if (p.isSample) ...[
                        const SizedBox(width: 6),
                        const SampleBadge(),
                      ],
                    ],
                  ),
                  Text('${p.department} · ${yearLabel(p.year)}'),
                  Text(
                    p.college,
                    style: TextStyle(color: scheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ],
        ),
        if (p.bio.isNotEmpty) ...[const SizedBox(height: 12), Text(p.bio)],
        SectionTitle(
          'Skills',
          trailing: const SourceBadge(EvidenceSource.selfReported),
        ),
        SkillWrap(p.skills),
        if (p.interests.isNotEmpty) ...[
          const SectionTitle('Interests'),
          SkillWrap(p.interests),
        ],
        if (links.isNotEmpty) ...[
          SectionTitle(
            'Coding profiles',
            trailing: const SourceBadge(EvidenceSource.inferred),
          ),
          for (final (name, url, icon) in links)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(icon),
              title: Text(name),
              subtitle: Text(url!, overflow: TextOverflow.ellipsis),
              trailing: const Icon(Icons.open_in_new_rounded, size: 18),
              onTap: () => openLink(context, url),
            ),
        ],
        const SectionTitle('Contributions'),
        if (view.contributions.isEmpty)
          Text(
            view.isMe
                ? 'Join a project through TeamUp. Accepted roles are '
                      'confirmed by the project owner and show here.'
                : 'No contributions yet.',
            style: TextStyle(color: scheme.onSurfaceVariant),
          ),
        for (final c in view.contributions)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _ContributionCard(
              view: c,
              isMe: view.isMe,
              onChanged: () {
                reload();
                appState.bump();
              },
            ),
          ),
        SectionTitle('Projects (${view.projects.length})'),
        if (view.projects.isEmpty)
          Text(
            'No published projects.',
            style: TextStyle(color: scheme.onSurfaceVariant),
          ),
        for (final pr in view.projects) _ProjectTile(project: pr),
        if (view.isMe && saved.isNotEmpty) ...[
          SectionTitle('Saved projects (${saved.length})'),
          for (final s in saved) _ProjectTile(project: s.project),
        ],
      ],
    );
  }
}

class _ContributionCard extends StatelessWidget {
  const _ContributionCard({
    required this.view,
    required this.isMe,
    required this.onChanged,
  });

  final ContributionView view;
  final bool isMe;
  final VoidCallback onChanged;

  Future<void> _addSummary(BuildContext context) async {
    final controller = TextEditingController(text: view.contribution.summary);
    final text = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('What did you contribute?'),
        content: TextField(
          controller: controller,
          maxLines: 3,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'e.g. Built the chat UI and onboarding screens',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (text == null || text.trim().isEmpty) return;
    try {
      await client.teamUp.addContributionSummary(view.contribution.id!, text);
      onChanged();
    } catch (e) {
      if (context.mounted) showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = view.contribution;
    final scheme = Theme.of(context).colorScheme;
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
                    '${c.role} · ${view.projectTitle}',
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
                const SourceBadge(EvidenceSource.verified),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              view.projectIsSample
                  ? 'Role accepted (demo: sample project owner)'
                  : 'Role confirmed by the project owner',
              style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 13),
            ),
            const SizedBox(height: 8),
            SkillWrap(c.skills),
            if (c.summary != null) ...[
              const SizedBox(height: 10),
              Text('"${c.summary}"'),
              const SizedBox(height: 6),
              c.summaryConfirmed
                  ? const Tag(
                      'Summary confirmed by owner',
                      icon: Icons.verified_rounded,
                      color: Color(0xFFDCFCE7),
                      textColor: Color(0xFF166534),
                    )
                  : const Tag(
                      'Awaiting owner confirmation',
                      icon: Icons.hourglass_top_rounded,
                      color: Color(0xFFFFF4D6),
                      textColor: Color(0xFF8A5A00),
                    ),
            ],
            if (isMe) ...[
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (view.projectIsSample &&
                      c.summary != null &&
                      !c.summaryConfirmed)
                    TextButton(
                      onPressed: () async {
                        try {
                          await client.teamUp.confirmContribution(c.id!);
                          onChanged();
                        } catch (e) {
                          if (context.mounted) showError(context, e);
                        }
                      },
                      child: const Text('Demo: owner confirms'),
                    ),
                  OutlinedButton(
                    onPressed: () => _addSummary(context),
                    child: Text(
                      c.summary == null ? 'Add what you built' : 'Edit',
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ProjectTile extends StatelessWidget {
  const _ProjectTile({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: coverFor(project.coverStyle).first,
        foregroundColor: Colors.white,
        child: Icon(categoryIcon(project.category), size: 20),
      ),
      title: Text(project.title),
      subtitle: Text(
        '${stageLabel(project.stage)} · ${project.tagline}',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => ProjectDetailScreen(projectId: project.id!),
        ),
      ),
    );
  }
}
