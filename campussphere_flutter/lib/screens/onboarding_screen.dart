import 'package:campussphere_client/campussphere_client.dart';
import 'package:flutter/material.dart';

import '../client.dart';
import '../state/app_state.dart';
import '../theme.dart';
import '../widgets/common.dart';

/// Creates the profile on first sign-in, and edits it later ([existing]).
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, this.existing});

  final StudentProfile? existing;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _name = TextEditingController();
  final _college = TextEditingController();
  final _department = TextEditingController();
  final _bio = TextEditingController();
  final _customSkill = TextEditingController();
  final _github = TextEditingController();
  final _leetcode = TextEditingController();
  final _codechef = TextEditingController();
  final _linkedin = TextEditingController();

  int _year = 2;
  double _hours = 6;
  final _skills = <String>{};
  final _interests = <String>{};
  String? _goal;
  bool _consent = false;
  bool _saving = false;

  late final Future<(List<CareerTrackInfo>, List<String>)> _catalog;

  bool get _editing => widget.existing != null;

  @override
  void initState() {
    super.initState();
    _catalog = () async {
      final tracks = await client.profile.careerTracks();
      final skills = await client.profile.skillCatalog();
      return (tracks, skills);
    }();
    final p = widget.existing;
    if (p != null) {
      _name.text = p.fullName;
      _college.text = p.college;
      _department.text = p.department;
      _bio.text = p.bio;
      _github.text = p.githubUrl ?? '';
      _leetcode.text = p.leetcodeUrl ?? '';
      _codechef.text = p.codechefUrl ?? '';
      _linkedin.text = p.linkedinUrl ?? '';
      _year = p.year;
      _hours = p.weeklyHours.toDouble();
      _skills.addAll(p.skills);
      _interests.addAll(p.interests);
      _goal = p.careerGoal;
      _consent = p.linksConsent;
    }
  }

  @override
  void dispose() {
    for (final c in [
      _name,
      _college,
      _department,
      _bio,
      _customSkill,
      _github,
      _leetcode,
      _codechef,
      _linkedin,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _opt(TextEditingController c) =>
      c.text.trim().isEmpty ? null : c.text.trim();

  Future<void> _save() async {
    if (_name.text.trim().isEmpty || _college.text.trim().isEmpty) {
      showMessage(context, 'Please add your name and college.');
      return;
    }
    if (_skills.isEmpty) {
      showMessage(context, 'Pick at least one skill you have.');
      return;
    }
    setState(() => _saving = true);
    try {
      final base =
          widget.existing ??
          StudentProfile(
            fullName: '',
            college: '',
            department: '',
            year: 1,
            skills: [],
            interests: [],
          );
      final saved = await client.profile.save(
        base.copyWith(
          fullName: _name.text.trim(),
          college: _college.text.trim(),
          department: _department.text.trim(),
          bio: _bio.text.trim(),
          year: _year,
          skills: _skills.toList(),
          interests: _interests.toList(),
          careerGoal: _goal,
          weeklyHours: _hours.round(),
          githubUrl: _opt(_github),
          leetcodeUrl: _opt(_leetcode),
          codechefUrl: _opt(_codechef),
          linkedinUrl: _opt(_linkedin),
          linksConsent: _consent,
        ),
      );
      // Build or refresh the roadmap for the (possibly new) goal.
      if (saved.careerGoal != null) {
        if (saved.careerGoal != widget.existing?.careerGoal) {
          await client.career.setGoal(saved.careerGoal!);
        } else {
          await client.career.regenerateRoadmap();
        }
      }
      appState.setProfile(saved);
      appState.bump();
      if (_editing && mounted) Navigator.of(context).pop();
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(_editing ? 'Edit profile' : 'Set up your profile'),
        automaticallyImplyLeading: _editing,
      ),
      body: FutureBuilder(
        future: _catalog,
        builder: (context, snap) {
          if (snap.hasError) {
            return ErrorView(
              error: snap.error!,
              onRetry: () => setState(() {}),
            );
          }
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final (tracks, catalog) = snap.data!;
          final allSkills = {...catalog, ..._skills}.toList();
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 120),
            children: [
              if (!_editing)
                Text(
                  'Tell us where you are and where you want to go. '
                  'CampusSphere uses this to match you with projects, '
                  'teammates and opportunities.',
                  style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
                ),
              const SectionTitle('About you'),
              TextField(
                controller: _name,
                decoration: const InputDecoration(labelText: 'Full name'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _college,
                decoration: const InputDecoration(labelText: 'College'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _department,
                decoration: const InputDecoration(
                  labelText: 'Department (e.g. CSE)',
                ),
              ),
              const SizedBox(height: 12),
              Text('Year', style: theme.textTheme.labelLarge),
              const SizedBox(height: 6),
              SegmentedButton<int>(
                segments: [
                  for (var y = 1; y <= 5; y++)
                    ButtonSegment(value: y, label: Text('$y')),
                ],
                selected: {_year},
                onSelectionChanged: (s) => setState(() => _year = s.first),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _bio,
                maxLines: 2,
                decoration: const InputDecoration(labelText: 'Short bio'),
              ),
              const SectionTitle('Skills you have'),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final s in allSkills)
                    FilterChip(
                      label: Text(s),
                      selected: _skills.contains(s),
                      onSelected: (v) => setState(
                        () => v ? _skills.add(s) : _skills.remove(s),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _customSkill,
                decoration: InputDecoration(
                  labelText: 'Add another skill',
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.add_rounded),
                    onPressed: _addCustomSkill,
                  ),
                ),
                onSubmitted: (_) => _addCustomSkill(),
              ),
              const SectionTitle('Interests'),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final c in projectCategories.where((c) => c != 'Other'))
                    FilterChip(
                      avatar: Icon(categoryIcon(c), size: 16),
                      label: Text(c),
                      selected: _interests.contains(c),
                      onSelected: (v) => setState(
                        () => v ? _interests.add(c) : _interests.remove(c),
                      ),
                    ),
                ],
              ),
              const SectionTitle('Career goal'),
              for (final t in tracks)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _TrackTile(
                    track: t,
                    selected: _goal == t.key,
                    onTap: () => setState(() => _goal = t.key),
                  ),
                ),
              const SectionTitle('Time you can give each week'),
              Row(
                children: [
                  Expanded(
                    child: Slider(
                      value: _hours,
                      min: 2,
                      max: 20,
                      divisions: 18,
                      label: '${_hours.round()} h',
                      onChanged: (v) => setState(() => _hours = v),
                    ),
                  ),
                  Text('${_hours.round()} h/week'),
                ],
              ),
              const SectionTitle('Coding profiles (optional)'),
              Text(
                'Add links only. CampusSphere never asks for your passwords '
                'and does not scrape these sites; a link counts as an '
                '"inferred" signal, never as verified.',
                style: TextStyle(
                  color: theme.colorScheme.onSurfaceVariant,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 12),
              _linkField(_github, 'GitHub URL', Icons.code_rounded),
              _linkField(_leetcode, 'LeetCode URL', Icons.terminal_rounded),
              _linkField(_codechef, 'CodeChef URL', Icons.restaurant_rounded),
              _linkField(_linkedin, 'LinkedIn URL', Icons.work_outline_rounded),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                value: _consent,
                onChanged: (v) => setState(() => _consent = v ?? false),
                title: const Text(
                  'Show these links on my profile and use them in my '
                  'CareerCompass assessment',
                ),
                controlAffinity: ListTileControlAffinity.leading,
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: FilledButton(
            onPressed: _saving ? null : _save,
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(52),
            ),
            child: _saving
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(strokeWidth: 2.5),
                  )
                : Text(_editing ? 'Save changes' : 'Start exploring'),
          ),
        ),
      ),
    );
  }

  void _addCustomSkill() {
    final s = _customSkill.text.trim();
    if (s.isEmpty) return;
    setState(() {
      _skills.add(s);
      _customSkill.clear();
    });
  }

  Widget _linkField(TextEditingController c, String label, IconData icon) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: TextField(
          controller: c,
          keyboardType: TextInputType.url,
          decoration: InputDecoration(
            labelText: label,
            prefixIcon: Icon(icon),
          ),
        ),
      );
}

class _TrackTile extends StatelessWidget {
  const _TrackTile({
    required this.track,
    required this.selected,
    required this.onTap,
  });

  final CareerTrackInfo track;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: selected ? scheme.primaryContainer : scheme.surfaceContainerLowest,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: selected ? scheme.primary : scheme.outlineVariant,
              width: selected ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              Icon(
                selected
                    ? Icons.radio_button_checked_rounded
                    : Icons.radio_button_off_rounded,
                color: scheme.primary,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      track.title,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      track.description,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
