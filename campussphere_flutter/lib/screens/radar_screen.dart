import 'package:campussphere_client/campussphere_client.dart';
import 'package:flutter/material.dart';

import '../client.dart';
import '../state/app_state.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'plan_screen.dart';

/// Opportunity Radar: discover opportunities and track saved ones.
class RadarScreen extends StatelessWidget {
  const RadarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Opportunity Radar'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Discover'),
              Tab(text: 'My tracker'),
            ],
          ),
        ),
        body: const TabBarView(children: [_Discover(), _Tracker()]),
      ),
    );
  }
}

class _Discover extends StatefulWidget {
  const _Discover();

  @override
  State<_Discover> createState() => _DiscoverState();
}

class _DiscoverState extends State<_Discover> {
  OpportunityType? _type;

  @override
  Widget build(BuildContext context) {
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
                  label: const Text('For you'),
                  selected: _type == null,
                  onSelected: (_) => setState(() => _type = null),
                ),
              ),
              for (final t in OpportunityType.values)
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: ChoiceChip(
                    avatar: Icon(opportunityIcon(t), size: 16),
                    label: Text(opportunityTypeLabel(t)),
                    selected: _type == t,
                    onSelected: (_) => setState(() => _type = t),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: AsyncView<List<OpportunityView>>(
            key: ValueKey(_type),
            load: () => client.opportunity.list(_type, null),
            reloadOn: appState.revision,
            builder: (context, items, reload) {
              if (items.isEmpty) {
                return const EmptyState(
                  icon: Icons.radar_rounded,
                  title: 'Nothing upcoming',
                  message: 'No open opportunities of this type right now.',
                );
              }
              return ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                itemCount: items.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, i) =>
                    _OpportunityCard(view: items[i], onChanged: reload),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _OpportunityCard extends StatefulWidget {
  const _OpportunityCard({required this.view, required this.onChanged});

  final OpportunityView view;
  final VoidCallback onChanged;

  @override
  State<_OpportunityCard> createState() => _OpportunityCardState();
}

class _OpportunityCardState extends State<_OpportunityCard> {
  bool _busy = false;

  Future<void> _saveAndPlan() async {
    setState(() => _busy = true);
    try {
      final plan = await client.opportunity.save(widget.view.opportunity.id!);
      appState.bump();
      if (mounted) {
        await Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => PlanScreen(savedId: plan.view.saved!.id!),
          ),
        );
      }
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final v = widget.view;
    final o = v.opportunity;
    final scheme = Theme.of(context).colorScheme;
    final urgency = urgencyColor(v.daysLeft);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundColor: scheme.primaryContainer,
                  child: Icon(opportunityIcon(o.type), color: scheme.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        o.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 15.5,
                        ),
                      ),
                      Text(
                        '${o.organizer} · ${o.mode}',
                        style: TextStyle(
                          color: scheme.onSurfaceVariant,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                MatchPill(v.match),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                Tag(opportunityTypeLabel(o.type)),
                if (v.nextDeadline != null)
                  Tag(
                    '${v.nextDeadlineLabel} · ${relativeDays(v.daysLeft)} '
                    '(${shortDate(v.nextDeadline!)})',
                    icon: Icons.schedule_rounded,
                    color: urgency.withValues(alpha: 0.12),
                    textColor: urgency,
                  ),
                if (o.isSample) const SampleBadge(label: 'Sample dates'),
              ],
            ),
            const SizedBox(height: 10),
            Text(o.description),
            const SizedBox(height: 8),
            ReasonList(v.match.reasons.take(3).toList()),
            const SizedBox(height: 8),
            Row(
              children: [
                if (o.officialUrl != null)
                  TextButton.icon(
                    onPressed: () => openLink(context, o.officialUrl!),
                    icon: const Icon(Icons.open_in_new_rounded, size: 18),
                    label: const Text('Official site'),
                  ),
                const Spacer(),
                if (v.saved != null)
                  FilledButton.tonalIcon(
                    onPressed: () async {
                      await Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => PlanScreen(savedId: v.saved!.id!),
                        ),
                      );
                      widget.onChanged();
                    },
                    icon: const Icon(Icons.checklist_rounded),
                    label: const Text('Open plan'),
                  )
                else
                  FilledButton.icon(
                    onPressed: _busy ? null : _saveAndPlan,
                    icon: const Icon(Icons.bookmark_add_rounded),
                    label: const Text('Save & plan'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Tracker extends StatelessWidget {
  const _Tracker();

  @override
  Widget build(BuildContext context) {
    return AsyncView<List<PrepPlan>>(
      load: client.opportunity.tracker,
      reloadOn: appState.revision,
      builder: (context, plans, reload) {
        if (plans.isEmpty) {
          return const EmptyState(
            icon: Icons.event_available_rounded,
            title: 'Nothing tracked yet',
            message:
                'Save an opportunity to get a preparation plan that adapts '
                'to your deadline.',
          );
        }
        final upcoming = _upcoming(plans);
        return RefreshIndicator(
          onRefresh: () async => reload(),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
            children: [
              for (final p in plans)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _PlanSummaryCard(plan: p, onChanged: reload),
                ),
              const SectionTitle('Upcoming commitments'),
              for (final (date, items) in upcoming)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 64,
                        child: Text(
                          shortDate(date),
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            for (final (label, isDeadline) in items)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 4),
                                child: Row(
                                  children: [
                                    Icon(
                                      isDeadline
                                          ? Icons.flag_rounded
                                          : Icons.circle_outlined,
                                      size: 14,
                                      color: isDeadline
                                          ? const Color(0xFFDC2626)
                                          : Theme.of(
                                              context,
                                            ).colorScheme.primary,
                                    ),
                                    const SizedBox(width: 6),
                                    Expanded(child: Text(label)),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  /// Open tasks and deadlines grouped by local date, soonest first.
  List<(DateTime, List<(String, bool)>)> _upcoming(List<PrepPlan> plans) {
    final byDay = <DateTime, List<(String, bool)>>{};
    void add(DateTime when, String label, bool isDeadline) {
      final l = when.toLocal();
      (byDay[DateTime(l.year, l.month, l.day)] ??= []).add((label, isDeadline));
    }

    final now = DateTime.now();
    for (final p in plans) {
      final o = p.view.opportunity;
      final short = o.title.replaceAll(RegExp(r' \(sample.*\)$'), '');
      if (o.registrationDeadline?.isAfter(now) ?? false) {
        add(o.registrationDeadline!, '$short: registration closes', true);
      }
      if (o.submissionDeadline?.isAfter(now) ?? false) {
        add(o.submissionDeadline!, '$short: submission due', true);
      }
      for (final t in p.tasks.where((t) => !t.completed)) {
        add(t.dueDate, '$short: ${t.title}', false);
      }
    }
    final days = byDay.keys.toList()..sort();
    return [for (final d in days.take(10)) (d, byDay[d]!)];
  }
}

class _PlanSummaryCard extends StatelessWidget {
  const _PlanSummaryCard({required this.plan, required this.onChanged});

  final PrepPlan plan;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final v = plan.view;
    final scheme = Theme.of(context).colorScheme;
    final total = plan.tasks.length;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () async {
          await Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => PlanScreen(savedId: v.saved!.id!),
            ),
          );
          onChanged();
        },
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      v.opportunity.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 15.5,
                      ),
                    ),
                  ),
                  Tag(
                    relativeDays(v.daysLeft),
                    color: urgencyColor(v.daysLeft).withValues(alpha: 0.12),
                    textColor: urgencyColor(v.daysLeft),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: total == 0 ? 0 : plan.completedCount / total,
                minHeight: 7,
                borderRadius: BorderRadius.circular(8),
              ),
              const SizedBox(height: 6),
              Text(
                '${plan.completedCount}/$total steps done · '
                '${v.saved!.status.name}'
                '${plan.overdueCount > 0 ? ' · ${plan.overdueCount} behind' : ''}',
                style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 13),
              ),
              if (plan.nextTask != null) ...[
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.bolt_rounded, color: scheme.primary, size: 20),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            plan.nextTask!.title,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          if (plan.nextTaskReason != null)
                            Text(
                              plan.nextTaskReason!,
                              style: TextStyle(
                                color: scheme.onSurfaceVariant,
                                fontSize: 12.5,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
