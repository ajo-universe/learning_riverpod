import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_exception.dart';
import '../../../comments/presentation/views/comments_section.dart';
import '../../data/models/post_model.dart';
import '../viewmodels/post_detail_viewmodel.dart';
import '../viewmodels/posts_viewmodel.dart';
import 'widgets/post_form_dialog.dart';

/// Detail page for a single post (`GET /posts/{id}`) and its comments.
class PostDetailPage extends ConsumerStatefulWidget {
  const PostDetailPage({
    super.key,
    required this.postId,
  });

  final int postId;

  @override
  ConsumerState<PostDetailPage> createState() => _PostDetailPageState();
}

class _PostDetailPageState extends ConsumerState<PostDetailPage> {
  bool _isSubmitting = false;

  Future<void> _handlePut(PostModel post) async {
    final result = await PostFormDialog.show(
      context,
      mode: PostFormMode.put,
      initialPost: post,
    );
    if (result == null || !mounted) return;

    setState(() => _isSubmitting = true);
    try {
      await ref
          .read(postDetailViewModelProvider(widget.postId).notifier)
          .updatePostPut(
            userId: result.userId ?? post.userId,
            title: result.title ?? post.title,
            body: result.body ?? post.body,
          );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('PUT /posts/${widget.postId} berhasil.'),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      _showError(e);
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  Future<void> _handlePatch(PostModel post) async {
    final result = await PostFormDialog.show(
      context,
      mode: PostFormMode.patch,
      initialPost: post,
    );
    if (result == null || !mounted) return;

    setState(() => _isSubmitting = true);
    try {
      await ref
          .read(postDetailViewModelProvider(widget.postId).notifier)
          .patchPost(
            title: result.title,
            body: result.body,
          );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('PATCH /posts/${widget.postId} berhasil.'),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      _showError(e);
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  Future<void> _handleDelete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Post?'),
        content: Text(
          'Kirim DELETE /posts/${widget.postId} ke JSONPlaceholder?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() => _isSubmitting = true);
    try {
      await ref
          .read(postsViewModelProvider.notifier)
          .deletePost(widget.postId);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('DELETE /posts/${widget.postId} berhasil.'),
        ),
      );
      Navigator.of(context).pop();
    } catch (e) {
      if (!mounted) return;
      _showError(e);
      setState(() => _isSubmitting = false);
    }
  }

  void _showError(Object error) {
    final message =
        error is ApiException ? error.displayMessage : error.toString();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final postAsync = ref.watch(postDetailViewModelProvider(widget.postId));

    return Scaffold(
      appBar: AppBar(
        title: Text('GET /posts/${widget.postId}'),
        actions: [
          IconButton(
            tooltip: 'Muat ulang detail',
            onPressed: () {
              ref
                  .read(postDetailViewModelProvider(widget.postId).notifier)
                  .refresh();
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Column(
        children: [
          if (_isSubmitting) const LinearProgressIndicator(minHeight: 3),
          Expanded(
            child: postAsync.when(
              data: (post) => SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Card(
                      margin: EdgeInsets.zero,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                Chip(
                                  label: Text('Post #${post.id}'),
                                  visualDensity: VisualDensity.compact,
                                ),
                                Chip(
                                  label: Text('User ${post.userId}'),
                                  visualDensity: VisualDensity.compact,
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              post.title,
                              style: theme.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              post.body,
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                                height: 1.5,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                FilledButton.tonalIcon(
                                  onPressed:
                                      _isSubmitting ? null : () => _handlePut(post),
                                  icon: const Icon(Icons.edit_outlined, size: 18),
                                  label: const Text('PUT'),
                                ),
                                FilledButton.tonalIcon(
                                  onPressed: _isSubmitting
                                      ? null
                                      : () => _handlePatch(post),
                                  icon: const Icon(Icons.tune, size: 18),
                                  label: const Text('PATCH'),
                                ),
                                OutlinedButton.icon(
                                  onPressed: _isSubmitting ? null : _handleDelete,
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: Colors.red,
                                  ),
                                  icon: const Icon(Icons.delete_outline, size: 18),
                                  label: const Text('DELETE'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    CommentsSection(postId: post.id),
                  ],
                ),
              ),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) {
                final message = error is ApiException
                    ? error.displayMessage
                    : error.toString();
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(message, textAlign: TextAlign.center),
                        const SizedBox(height: 12),
                        FilledButton(
                          onPressed: () => ref
                              .read(
                                postDetailViewModelProvider(widget.postId)
                                    .notifier,
                              )
                              .refresh(),
                          child: const Text('Coba Lagi'),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
