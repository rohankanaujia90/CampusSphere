import 'package:campussphere_client/campussphere_client.dart';
import 'package:flutter/material.dart';

import '../client.dart';
import '../state/app_state.dart';
import 'common.dart';

/// Bottom sheet to apply for a role. Returns true when the application was
/// sent.
Future<bool> showApplySheet(BuildContext context, VacancyView view) async {
  final sent = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (context) => _ApplySheet(view: view),
  );
  return sent ?? false;
}

class _ApplySheet extends StatefulWidget {
  const _ApplySheet({required this.view});

  final VacancyView view;

  @override
  State<_ApplySheet> createState() => _ApplySheetState();
}

class _ApplySheetState extends State<_ApplySheet> {
  final _message = TextEditingController();
  final _portfolio = TextEditingController();
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    final me = appState.profile.value;
    final matched = widget.view.match.matchedSkills;
    _message.text = matched.isEmpty
        ? "Hi! I'd love to join as ${widget.view.vacancy.role}. I'm keen to "
              "learn ${widget.view.vacancy.requiredSkills.join(', ')} on a real "
              'project.'
        : "Hi! I'd love to join as ${widget.view.vacancy.role}. I've worked "
              "with ${matched.join(', ')} and can give "
              '${me?.weeklyHours ?? widget.view.vacancy.hoursPerWeek} h/week.';
    _portfolio.text = me?.githubUrl ?? '';
  }

  @override
  void dispose() {
    _message.dispose();
    _portfolio.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    setState(() => _sending = true);
    try {
      await client.teamUp.apply(
        widget.view.vacancy.id!,
        _message.text,
        _portfolio.text.trim().isEmpty ? null : _portfolio.text.trim(),
      );
      appState.bump();
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final v = widget.view;
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        20 + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Apply: ${v.vacancy.role}',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            v.projectTitle,
            style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 12),
          Row(children: [MatchPill(v.match)]),
          const SizedBox(height: 8),
          ReasonList(v.match.reasons),
          const SizedBox(height: 12),
          TextField(
            controller: _message,
            maxLines: 4,
            decoration: const InputDecoration(
              labelText: 'Short introduction',
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _portfolio,
            decoration: const InputDecoration(
              labelText: 'Portfolio or GitHub link (optional)',
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(50),
            ),
            onPressed: _sending ? null : _send,
            icon: const Icon(Icons.send_rounded),
            label: const Text('Send application'),
          ),
        ],
      ),
    );
  }
}
