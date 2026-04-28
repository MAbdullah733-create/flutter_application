import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/post.dart';
import '../widgets/post_card.dart';
import 'view_post_screen.dart';
import 'write_post_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
     
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchCtrl = TextEditingController();
  List<Post> _allPosts = [];
  bool _loading = true;
  bool _selectionMode = false;
  final Set<int> _selectedIds = {};

  @override
  void initState() {
    super.initState();
    _loadPosts();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  void _showSnack(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _loadPosts() async {
    setState(() => _loading = true);
    try {
      final list = await DatabaseHelper.instance.getAllPosts();
      if (mounted) {
        setState(() {
          _allPosts = list;
          _loading = false;
          _selectedIds.removeWhere(
            (id) => !list.any((p) => p.id == id),
          );
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _loading = false);
        _showSnack('Could not load posts: $e');
      }
    }
  }

  String get _query => _searchCtrl.text.trim().toLowerCase();

  List<Post> get _visiblePosts {
    final q = _query;
    if (q.isEmpty) return _allPosts;
    return _allPosts.where((p) {
      final t = p.title.toLowerCase();
      final b = p.body.toLowerCase();
      return t.contains(q) || b.contains(q);
    }).toList();
  }

  void _exitSelectionMode() {
    setState(() {
      _selectionMode = false;
      _selectedIds.clear();
    });
  }

  void _onLongPressPost(Post post) {
    final id = post.id;
    if (id == null) return;
    setState(() {
      _selectionMode = true;
      _selectedIds.add(id);
    });
  }

  Future<void> _onTapPost(Post post) async {
    final id = post.id;
    if (id == null) return;

    if (_selectionMode) {
      setState(() {
        if (_selectedIds.contains(id)) {
          _selectedIds.remove(id);
          if (_selectedIds.isEmpty) _selectionMode = false;
        } else {
          _selectedIds.add(id);
        }
      });
      return;
    }

    final changed = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => ViewPostScreen(post: post),
      ),
    );
    if (changed == true) await _loadPosts();
  }

  Future<void> _confirmDeleteSelected() async {
    if (_selectedIds.isEmpty) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Delete ${_selectedIds.length} post(s)?'),
        content: const Text(
          'Selected posts will be removed from your device. This cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete all'),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    try {
      await DatabaseHelper.instance.deletePosts(_selectedIds.toList());
      _exitSelectionMode();
      await _loadPosts();
      if (mounted) _showSnack('Posts deleted');
    } catch (e) {
      if (mounted) _showSnack('Could not delete: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final visible = _visiblePosts;

    return Scaffold(
      appBar: AppBar(
        title: _selectionMode
            ? Text('${_selectedIds.length} selected')
            : const Text('MyBlog'),
        leading: _selectionMode
            ? IconButton(
                icon: const Icon(Icons.close),
                onPressed: _exitSelectionMode,
              )
            : null,
        actions: [
          if (_selectionMode)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed:
                  _selectedIds.isEmpty ? null : _confirmDeleteSelected,
            ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: SearchBar(
              controller: _searchCtrl,
              hintText: 'Search posts…',
              leading: const Icon(Icons.search),
              trailing: [
                if (_query.isNotEmpty)
                  IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _searchCtrl.clear();
                      setState(() {});
                    },
                  ),
              ],
              onChanged: (_) => setState(() {}),
            ),
          ),
        ),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : visible.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.article_outlined,
                          size: 64,
                          color: theme.colorScheme.outline,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _query.isEmpty
                              ? 'No posts yet.\nTap + to write your first post.'
                              : 'No posts match your search.',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _loadPosts,
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                    itemCount: visible.length,
                    itemBuilder: (context, index) {
                      final post = visible[index];
                      final id = post.id;
                      final selected =
                          id != null && _selectedIds.contains(id);

                      final card = PostCard(
                        post: post,
                        selectionMode: _selectionMode,
                        isSelected: selected,
                        onTap: () => _onTapPost(post),
                        onLongPress: () => _onLongPressPost(post),
                      );

                      if (_selectionMode || id == null) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: card,
                        );
                      }

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Dismissible(
                          key: ValueKey('post_$id'),
                          direction: DismissDirection.endToStart,
                          confirmDismiss: (_) async {
                            final ok = await showDialog<bool>(
                              context: context,
                              builder: (ctx) => AlertDialog(
                                title: const Text('Delete post?'),
                                content: const Text(
                                  'This post will be removed from your device.',
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(ctx, false),
                                    child: const Text('Cancel'),
                                  ),
                                  FilledButton(
                                    onPressed: () =>
                                        Navigator.pop(ctx, true),
                                    child: const Text('Delete'),
                                  ),
                                ],
                              ),
                            );
                            return ok ?? false;
                          },
                          onDismissed: (_) async {
                            try {
                              await DatabaseHelper.instance.deletePost(id);
                              if (!mounted) return;
                              setState(() {
                                _allPosts.removeWhere((p) => p.id == id);
                              });
                              _showSnack('Post deleted');
                            } catch (e) {
                              if (mounted) {
                                _showSnack('Could not delete: $e');
                              }
                              await _loadPosts();
                            }
                          },
                          background: Container(
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(right: 24),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.errorContainer,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Icon(
                              Icons.delete_outline,
                              color: theme.colorScheme.onErrorContainer,
                              size: 32,
                            ),
                          ),
                          child: card,
                        ),
                      );
                    },
                  ),
                ),
      floatingActionButton: _selectionMode
          ? null
          : FloatingActionButton.extended(
              onPressed: () async {
                final saved = await Navigator.push<bool>(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const WritePostScreen(),
                  ),
                );
                if (saved == true) await _loadPosts();
              },
              icon: const Icon(Icons.edit_note),
              label: const Text('New post'),
            ),
    );
  }
}
