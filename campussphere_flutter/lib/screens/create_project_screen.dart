import 'package:campussphere_client/campussphere_client.dart';
import 'package:flutter/material.dart';

import '../client.dart';
import '../theme.dart';
import '../widgets/common.dart';

/// Publishes a project with its Project DNA and first open roles.
class CreateProjectScreen extends StatefulWidget {
  const CreateProjectScreen({super.key});

  @override
  State<CreateProjectScreen> createState() => _CreateProjectScreenState();
}

class _CreateProjectScreenState extends State<CreateProjectScreen> {
  final _title = TextEditingController();
  final _tagline = TextEditingController();
  final _description = TextEditingController();
  final _tech = TextEditingController();
  final _skills = TextEditingController();
  final _contributions = TextEditingController(text: 'UI development, Testing');
  final _repo = TextEditingController();
  final _demo = TextEditingController();
  String _category = 'App';
  ProjectStage _stage = ProjectStage.prototype;
  double _hours = 5;
  int _cover = 0;
  final _roles = <_RoleDraft>[_RoleDraft()];
  bool _saving = false;

  List<String> _split(String s) =>
      s.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();

  Future<void> _publish() async {
    setState(() => _saving = true);
    try {
      await client.project.create(
        Project(
          ownerId: 0, // Set by the server.
          title: _title.text,
          tagline: _tagline.text,
          description: _description.text.trim(),
          category: _category,
          techStack: _split(_tech.text),
          requiredSkills: _split(_skills.text),
          stage: _stage,
          weeklyCommitmentHours: _hours.round(),
          contributionTypes: _split(_contributions.text),
          repoUrl: _repo.text.trim().isEmpty ? null : _repo.text.trim(),
          demoUrl: _demo.text.trim().isEmpty ? null : _demo.text.trim(),
          coverStyle: _cover,
        ),
        [
          for (final r in _roles)
            if (r.role.text.trim().isNotEmpty)
              ProjectVacancy(
                projectId: 0,
                role: r.role.text.trim(),
                responsibilities: r.responsibilities.text.trim(),
                requiredSkills: _split(r.skills.text),
                niceToHaveSkills: _split(r.nice.text),
                hoursPerWeek: r.hours.round(),
              ),
        ],
      );
      if (mounted) {
        showMessage(context, 'Project published');
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Publish a project')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 120),
        children: [
          TextField(
            controller: _title,
            decoration: const InputDecoration(labelText: 'Project title'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _tagline,
            decoration: const InputDecoration(labelText: 'One-line tagline'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _description,
            maxLines: 4,
            decoration: const InputDecoration(
              labelText: 'What does it do, and why?',
              alignLabelWithHint: true,
            ),
          ),
          const SectionTitle('Project DNA'),
          DropdownButtonFormField(
            initialValue: _category,
            decoration: const InputDecoration(labelText: 'Category'),
            items: [
              for (final c in projectCategories)
                DropdownMenuItem(value: c, child: Text(c)),
            ],
            onChanged: (v) => setState(() => _category = v!),
          ),
          const SizedBox(height: 12),
          SegmentedButton<ProjectStage>(
            segments: [
              for (final s in ProjectStage.values)
                ButtonSegment(value: s, label: Text(stageLabel(s))),
            ],
            selected: {_stage},
            onSelectionChanged: (s) => setState(() => _stage = s.first),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _tech,
            decoration: const InputDecoration(
              labelText: 'Technologies (comma separated)',
              hintText: 'Flutter, Dart, Serverpod',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _skills,
            decoration: const InputDecoration(
              labelText: 'Skills contributors need',
              hintText: 'Flutter, REST APIs',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _contributions,
            decoration: const InputDecoration(
              labelText: 'Contribution types welcome',
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Text('Commitment'),
              Expanded(
                child: Slider(
                  value: _hours,
                  min: 1,
                  max: 15,
                  divisions: 14,
                  label: '${_hours.round()} h',
                  onChanged: (v) => setState(() => _hours = v),
                ),
              ),
              Text('${_hours.round()} h/week'),
            ],
          ),
          const SizedBox(height: 4),
          const Text('Cover'),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              for (var i = 0; i < coverGradients.length; i++)
                GestureDetector(
                  onTap: () => setState(() => _cover = i),
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: coverGradients[i]),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        width: 3,
                        color: _cover == i ? Colors.black : Colors.transparent,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _repo,
            decoration: const InputDecoration(labelText: 'Repository URL'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _demo,
            decoration: const InputDecoration(
              labelText: 'Live demo or video URL',
            ),
          ),
          SectionTitle(
            'Open roles',
            trailing: TextButton.icon(
              onPressed: () => setState(() => _roles.add(_RoleDraft())),
              icon: const Icon(Icons.add_rounded),
              label: const Text('Add role'),
            ),
          ),
          for (final r in _roles)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      TextField(
                        controller: r.role,
                        decoration: const InputDecoration(
                          labelText: 'Role, e.g. Flutter developer',
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: r.responsibilities,
                        decoration: const InputDecoration(
                          labelText: 'Responsibilities',
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: r.skills,
                        decoration: const InputDecoration(
                          labelText: 'Required skills (comma separated)',
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: r.nice,
                        decoration: const InputDecoration(
                          labelText: 'Nice to have',
                        ),
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Slider(
                              value: r.hours,
                              min: 1,
                              max: 15,
                              divisions: 14,
                              onChanged: (v) => setState(() => r.hours = v),
                            ),
                          ),
                          Text('${r.hours.round()} h/week'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: FilledButton(
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(52),
            ),
            onPressed: _saving ? null : _publish,
            child: const Text('Publish project'),
          ),
        ),
      ),
    );
  }
}

class _RoleDraft {
  final role = TextEditingController();
  final responsibilities = TextEditingController();
  final skills = TextEditingController();
  final nice = TextEditingController();
  double hours = 5;
}
