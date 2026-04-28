import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

import '../database/database_helper.dart';
import '../models/post.dart';
import 'write_post_screen.dart';

class ViewPostScreen extends StatelessWidget {
  const ViewPostScreen({super.key, required this.post});

  final Post post;

  void _showSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  String _formatDate(String iso) {
    try {
      final dt = DateTime.parse(iso);
      return DateFormat.yMMMMEEEEd().add_jm().format(dt);
    } catch (_) {
      return iso;
    }
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete post?'),
        content: const Text(
          'This post will be removed from your device. This cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;

    try {
      if (post.id != null) {
        await DatabaseHelper.instance.deletePost(post.id!);
      }
      if (context.mounted) Navigator.pop(context, true);
    } catch (e) {
      if (context.mounted) _showSnack(context, 'Could not delete: $e');
    }
  }

  Future<void> _share(BuildContext context) async {
    final title = post.title.trim().isEmpty ? 'MyBlog post' : post.title;
    final text = '$title\n\n${post.body}';
    try {
      final path = post.imagePath;
      if (path != null && path.isNotEmpty && File(path).existsSync()) {
        await Share.shareXFiles(
          [XFile(path)],
          text: text,
          subject: title,
        );
      } else {
        await Share.share(text, subject: title);
      }
    } catch (e) {
      if (context.mounted) {
        _showSnack(context, 'Share failed: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasImage = post.imagePath != null &&
        post.imagePath!.isNotEmpty &&
        File(post.imagePath!).existsSync();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Post'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          if (hasImage) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: AspectRatio(
                aspectRatio: 16 / 10,
                child: Image.file(
                  File(post.imagePath!),
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: theme.colorScheme.surfaceContainerHigh,
                    alignment: Alignment.center,
                    child: Icon(Icons.broken_image_outlined,
                        size: 48, color: theme.colorScheme.outline),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
          Text(
            post.title.trim().isEmpty ? 'Untitled' : post.title,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _formatDate(post.createdAt),
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            post.body.isEmpty ? '—' : post.body,
            style: theme.textTheme.bodyLarge?.copyWith(height: 1.45),
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              Expanded(
                child: FilledButton.tonalIcon(
                  onPressed: () async {
                    final changed = await Navigator.push<bool>(
                      context,
                      MaterialPageRoute(
                        builder: (_) => WritePostScreen(existingPost: post),
                      ),
                    );
                    if (changed == true && context.mounted) {
                      Navigator.pop(context, true);
                    }
                  },
                  icon: const Icon(Icons.edit_outlined),
                  label: const Text('Edit'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.tonalIcon(
                  onPressed: () => _confirmDelete(context),
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('Delete'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => _share(context),
              icon: const Icon(Icons.share_outlined),
              label: const Text('Share'),
            ),
          ),
        ],
      ),
    );
  }
}
