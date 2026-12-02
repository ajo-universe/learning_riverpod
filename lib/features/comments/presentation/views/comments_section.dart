import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/network/api_exception.dart';
import '../viewmodels/comment_query.dart';
import '../viewmodels/comments_viewmodel.dart';
import 'widgets/comment_card.dart';

/// Displays comments for a specific [postId] with a toggle between
/// `GET /posts/{id}/comments` and `GET /comments?postId={id}`.
class CommentsSection extends ConsumerStatefulWidget {
  const CommentsSection({
    super.key,
    required this.postId,
  });

  final int postId;

  @override
  ConsumerState<CommentsSection> createState() => _CommentsSectionState();
}

class _CommentsSectionState extends ConsumerState<CommentsSection> {
  CommentFetchMode _mode = CommentFetchMode.nestedPath;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final query = CommentQuery(postId: widget.postId, mode: _mode);
    final commentsAsync = ref.watch(commentsViewModelProvider(query));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Comments',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const Spacer(),
            IconButton(
              tooltip: 'Muat ulang komentar',
              onPressed: () {
                ref.read(commentsViewModelProvider(query).notifier).refresh();
              },
              icon: const Icon(Icons.refresh, size: 20),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SegmentedButton<CommentFetchMode>(
          segments: const [
            ButtonSegment<CommentFetchMode>(
              value: CommentFetchMode.nestedPath,
              label: Text('/posts/:id/comments'),
              icon: Icon(Icons.account_tree_outlined, size: 16),
            ),
            ButtonSegment<CommentFetchMode>(
              value: CommentFetchMode.queryParam,
              label: Text('/comments?postId='),
              icon: Icon(Icons.filter_alt_outlined, size: 16),
            ),
          ],
          selected: {_mode},
          onSelectionChanged: (selection) {
            setState(() {
              _mode = selection.first;
            });
          },
        ),
        const SizedBox(height: 6),
        Text(
          'Endpoint aktif: ${query.endpointLabel}',
          style: theme.textTheme.labelSmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 12),
        commentsAsync.when(
          data: (comments) {
            if (comments.isEmpty) {
              return Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'Belum ada komentar untuk post ini.',
                  textAlign: TextAlign.center,
                ),
              );
            }
            return ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: comments.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) => CommentCard(
                comment: comments[index],
              ),
            );
          },
          loading: () => const Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (error, _) {
            final message =
                error is ApiException ? error.displayMessage : error.toString();
            return Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colorScheme.errorContainer.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    message,
                    style: TextStyle(color: colorScheme.onErrorContainer),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  FilledButton.tonal(
                    onPressed: () {
                      ref
                          .read(commentsViewModelProvider(query).notifier)
                          .refresh();
                    },
                    child: const Text('Coba Lagi'),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
