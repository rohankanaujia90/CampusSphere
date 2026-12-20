import 'package:campussphere_client/campussphere_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../client.dart';
import '../state/app_state.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'create_project_screen.dart';
import 'project_detail_screen.dart';

/// ProjectVerse: a vertical, Reels-style feed of student projects.
class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  String? _category;
  String? _query;
  final _reload = ValueNotifier(0);

  @override
  void initState() {
    super.initState();
    appState.revision.addListener(_refresh);
  }

  @override
  void dispose() {
    appState.revision.removeListener(_refresh);
    _reload.dispose();
    super.dispose();
  }

  void _refresh() => _reload.value++;

  Future<void> _search() async {
    final controller = TextEditingController(text: _query);
    final q = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Search projects'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Title or technology, e.g. Flutter',
          ),
          onSubmitted: (v) => Navigator.pop(context, v),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, ''),
            child: const Text('Clear'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: const Text('Search'),
          ),
        ],
      ),
    );
    if (q == null) return;
    setState(() => _query = q.trim().isEmpty ? null : q.trim());
    _refresh();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          AsyncView<List<FeedItem>>(
            key: ValueKey('$_category|$_query'),
            load: () => client.project.feed(_category, _query),
            reloadOn: _reload,
            builder: (context, items, reload) {
              if (items.isEmpty) {
                return const ColoredBox(
                  color: Colors.white,
                  child: EmptyState(
                    icon: Icons.search_off_rounded,
                    title: 'No projects here yet',
                    message: 'Try another category, or publish your own.',
                  ),
                );
              }
              return PageView.builder(
                scrollDirection: Axis.vertical,
                itemCount: items.length,
                itemBuilder: (context, i) => _ReelCard(
                  item: items[i],
                  onChanged: reload,
                ),
              );
            },
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 8, 0),
                  child: Row(
                    children: [
                      const Text(
                        'ProjectVerse',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        tooltip: 'Search',
                        color: Colors.white,
                        icon: Icon(
                          _query == null
                              ? Icons.search_rounded
                              : Icons.manage_search_rounded,
                        ),
                        onPressed: _search,
                      ),
                      IconButton(
                        tooltip: 'Publish a project',
                        color: Colors.white,
                        icon: const Icon(Icons.add_box_outlined),
                        onPressed: () async {
                          final created = await Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const CreateProjectScreen(),
                            ),
                          );
                          if (created == true) appState.bump();
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 44,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    children: [
                      _CategoryChip(
                        label: 'For you',
                        selected: _category == null,
                        onTap: () => setState(() => _category = null),
                      ),
                      for (final c in projectCategories)
                        _CategoryChip(
                          label: c,
                          selected: _category == c,
                          onTap: () => setState(() => _category = c),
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
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
      child: Material(
        color: selected ? Colors.white : Colors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            child: Text(
              label,
              style: TextStyle(
                color: selected ? Colors.black : Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ReelCard extends StatefulWidget {
  const _ReelCard({required this.item, required this.onChanged});

  final FeedItem item;
  final VoidCallback onChanged;

  @override
  State<_ReelCard> createState() => _ReelCardState();
}

class _ReelCardState extends State<_ReelCard> {
  late bool _liked = widget.item.isLiked;
  late int _likes = widget.item.project.likeCount;
  late bool _saved = widget.item.isBookmarked;

  Project get _p => widget.item.project;

  Future<void> _toggleLike() async {
    setState(() {
      _liked = !_liked;
      _likes += _liked ? 1 : -1;
    });
    try {
      final liked = await client.project.toggleLike(_p.id!);
      if (liked != _liked) {
        setState(() {
          _liked = liked;
          _likes += liked ? 1 : -1;
        });
      }
    } catch (e) {
      if (mounted) showError(context, e);
    }
  }

  Future<void> _toggleSave() async {
    try {
      final saved = await client.project.toggleBookmark(_p.id!);
      setState(() => _saved = saved);
      if (mounted) {
        showMessage(context, saved ? 'Saved to your profile' : 'Removed');
      }
    } catch (e) {
      if (mounted) showError(context, e);
    }
  }

  void _open({bool toRoles = false}) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ProjectDetailScreen(
          projectId: _p.id!,
          scrollToRoles: toRoles,
        ),
      ),
    );
    widget.onChanged();
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final colors = coverFor(_p.coverStyle);
    return GestureDetector(
      onTap: _open,
      onDoubleTap: _liked ? null : _toggleLike,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: colors,
          ),
        ),
        child: Stack(
          children: [
            // Large category glyph as the "demo" visual.
            Positioned(
              right: -40,
              top: 110,
              child: Icon(
                categoryIcon(_p.category),
                size: 280,
                color: Colors.white.withValues(alpha: 0.12),
              ),
            ),
            const Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Color(0xCC000000)],
                    stops: [0.35, 1],
                  ),
                ),
              ),
            ),
            Positioned(
              left: 18,
              right: 84,
              bottom: 24,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      _GlassTag(stageLabel(_p.stage)),
                      _GlassTag(_p.category),
                      MatchPill(item.match, onDark: true),
                      if (_p.isSample) const SampleBadge(),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _p.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _p.tagline,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.9),
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'by ${item.ownerName} · ${yearLabel(item.ownerYear)}',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.75),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final t in _p.techStack.take(5)) _GlassTag(t),
                    ],
                  ),
                  if (item.match.reasons.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(
                          Icons.auto_awesome_rounded,
                          size: 15,
                          color: Colors.white.withValues(alpha: 0.85),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            item.match.reasons.take(2).join(' · '),
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.85),
                              fontSize: 12.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                  if (item.openRoleCount > 0) ...[
                    const SizedBox(height: 14),
                    FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                      ),
                      onPressed: () => _open(toRoles: true),
                      icon: const Icon(Icons.handshake_rounded, size: 18),
                      label: Text(
                        'Collaborate · ${item.openRoleCount} open '
                        'role${item.openRoleCount == 1 ? '' : 's'}',
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Positioned(
              right: 10,
              bottom: 28,
              child: Column(
                children: [
                  _RailButton(
                    icon: _liked
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    color: _liked ? const Color(0xFFFF4D6D) : Colors.white,
                    label: '$_likes',
                    onTap: _toggleLike,
                  ),
                  _RailButton(
                    icon: Icons.mode_comment_outlined,
                    label: '${_p.commentCount}',
                    onTap: _open,
                  ),
                  _RailButton(
                    icon: _saved
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_border_rounded,
                    label: _saved ? 'Saved' : 'Save',
                    onTap: _toggleSave,
                  ),
                  _RailButton(
                    icon: Icons.share_rounded,
                    label: 'Share',
                    onTap: () {
                      Clipboard.setData(
                        ClipboardData(
                          text:
                              '${_p.title}: ${_p.tagline}'
                              '${_p.repoUrl == null ? '' : '\n${_p.repoUrl}'}',
                        ),
                      );
                      showMessage(context, 'Project summary copied');
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GlassTag extends StatelessWidget {
  const _GlassTag(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _RailButton extends StatelessWidget {
  const _RailButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color = Colors.white,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: InkResponse(
        onTap: onTap,
        radius: 32,
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
