import 'package:campussphere_client/campussphere_client.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../state/app_state.dart';

/// The subset of [skills] the signed-in student has listed.
List<String> overlapWithMe(List<String> skills) {
  final mine =
      appState.profile.value?.skills.map((s) => s.toLowerCase()).toSet() ??
      const <String>{};
  return skills.where((s) => mine.contains(s.toLowerCase())).toList();
}

/// A readable message for an error thrown by a client call.
String errorText(Object error) {
  if (error is CampusException) return error.message;
  return 'Something went wrong. Check that the server is running.';
}

void showError(BuildContext context, Object error) {
  final colors = Theme.of(context).colorScheme;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        errorText(error),
        style: TextStyle(color: colors.onErrorContainer),
      ),
      backgroundColor: colors.errorContainer,
    ),
  );
}

void showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}

Future<void> openLink(BuildContext context, String url) async {
  final ok = await launchUrl(
    Uri.parse(url),
    mode: LaunchMode.externalApplication,
  );
  if (!ok && context.mounted) showMessage(context, 'Could not open $url');
}

/// Loads [load] and shows a spinner, an error with retry, or [builder].
class AsyncView<T> extends StatefulWidget {
  const AsyncView({
    super.key,
    required this.load,
    required this.builder,
    this.reloadOn,
  });

  final Future<T> Function() load;
  final Widget Function(BuildContext context, T data, VoidCallback reload)
  builder;

  /// Reloads whenever this notifier changes.
  final Listenable? reloadOn;

  @override
  State<AsyncView<T>> createState() => _AsyncViewState<T>();
}

class _AsyncViewState<T> extends State<AsyncView<T>> {
  late Future<T> _future;

  @override
  void initState() {
    super.initState();
    _future = widget.load();
    widget.reloadOn?.addListener(_reload);
  }

  @override
  void dispose() {
    widget.reloadOn?.removeListener(_reload);
    super.dispose();
  }

  void _reload() {
    if (mounted) setState(() => _future = widget.load());
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: _future,
      builder: (context, snap) {
        if (snap.hasError) {
          return ErrorView(error: snap.error!, onRetry: _reload);
        }
        if (!snap.hasData && snap.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        return widget.builder(context, snap.data as T, _reload);
      },
    );
  }
}

class ErrorView extends StatelessWidget {
  const ErrorView({super.key, required this.error, required this.onRetry});

  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.cloud_off_rounded, size: 40),
            const SizedBox(height: 12),
            Text(errorText(error), textAlign: TextAlign.center),
            const SizedBox(height: 12),
            FilledButton.tonal(onPressed: onRetry, child: const Text('Retry')),
          ],
        ),
      ),
    );
  }
}

class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.action,
  });

  final IconData icon;
  final String title;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 44, color: theme.colorScheme.primary),
            const SizedBox(height: 12),
            Text(title, style: theme.textTheme.titleMedium),
            const SizedBox(height: 6),
            Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            if (action != null) ...[const SizedBox(height: 16), action!],
          ],
        ),
      ),
    );
  }
}

/// Small rounded label.
class Tag extends StatelessWidget {
  const Tag(
    this.label, {
    super.key,
    this.color,
    this.textColor,
    this.icon,
  });

  final String label;
  final Color? color;
  final Color? textColor;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final fg = textColor ?? scheme.onSecondaryContainer;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color ?? scheme.secondaryContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: fg),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}

/// Marks seed data so it is never mistaken for real activity.
class SampleBadge extends StatelessWidget {
  const SampleBadge({super.key, this.label = 'Sample'});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'Demo data seeded for the prototype',
      child: Tag(
        label,
        icon: Icons.science_outlined,
        color: const Color(0xFFFFF4D6),
        textColor: const Color(0xFF8A5A00),
      ),
    );
  }
}

/// Shows how trustworthy a piece of evidence is.
class SourceBadge extends StatelessWidget {
  const SourceBadge(this.source, {super.key});

  final EvidenceSource source;

  @override
  Widget build(BuildContext context) {
    return switch (source) {
      EvidenceSource.verified => const Tag(
        'Verified',
        icon: Icons.verified_rounded,
        color: Color(0xFFDCFCE7),
        textColor: Color(0xFF166534),
      ),
      EvidenceSource.selfReported => const Tag(
        'Self-reported',
        icon: Icons.person_outline_rounded,
        color: Color(0xFFE0E7FF),
        textColor: Color(0xFF3730A3),
      ),
      EvidenceSource.inferred => const Tag(
        'Inferred',
        icon: Icons.help_outline_rounded,
        color: Color(0xFFF1F5F9),
        textColor: Color(0xFF475569),
      ),
    };
  }
}

/// Match score pill: "86% match".
class MatchPill extends StatelessWidget {
  const MatchPill(this.match, {super.key, this.onDark = false});

  final MatchResult match;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final good = match.score >= 70;
    final mid = match.score >= 40;
    final color = good
        ? const Color(0xFF16A34A)
        : mid
        ? const Color(0xFFD97706)
        : const Color(0xFF64748B);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: onDark
            ? Colors.white.withValues(alpha: 0.18)
            : color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        match.isStretch && !good
            ? '${match.score}% · stretch'
            : '${match.score}% match',
        style: TextStyle(
          color: onDark ? Colors.white : color,
          fontWeight: FontWeight.w700,
          fontSize: 12,
        ),
      ),
    );
  }
}

class SkillWrap extends StatelessWidget {
  const SkillWrap(this.skills, {super.key, this.highlight = const []});

  final List<String> skills;
  final List<String> highlight;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final hi = highlight.map((s) => s.toLowerCase()).toSet();
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        for (final s in skills)
          hi.contains(s.toLowerCase())
              ? Tag(
                  s,
                  icon: Icons.check_rounded,
                  color: const Color(0xFFDCFCE7),
                  textColor: const Color(0xFF166534),
                )
              : Tag(
                  s,
                  color: scheme.surfaceContainerHigh,
                  textColor: scheme.onSurface,
                ),
      ],
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key, this.trailing});

  final String text;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 20, 0, 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              text,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

/// Bulleted explanation lines for a match.
class ReasonList extends StatelessWidget {
  const ReasonList(this.reasons, {super.key, this.color});

  final List<String> reasons;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = color ?? Theme.of(context).colorScheme.onSurfaceVariant;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final r in reasons)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 6, right: 8),
                  child: Icon(Icons.circle, size: 5, color: c),
                ),
                Expanded(
                  child: Text(r, style: TextStyle(color: c, fontSize: 13)),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

String relativeDays(int? days) {
  if (days == null) return 'No deadline';
  if (days <= 0) return 'Today';
  if (days == 1) return '1 day left';
  return '$days days left';
}

String shortDate(DateTime d) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  final l = d.toLocal();
  return '${l.day} ${months[l.month - 1]}';
}

Color urgencyColor(int? days) {
  if (days == null) return const Color(0xFF64748B);
  if (days <= 3) return const Color(0xFFDC2626);
  if (days <= 7) return const Color(0xFFD97706);
  return const Color(0xFF16A34A);
}
