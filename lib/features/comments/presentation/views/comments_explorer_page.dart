import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_exception.dart';
import '../viewmodels/comment_query.dart';
import '../viewmodels/comments_viewmodel.dart';
import 'widgets/comment_card.dart';

/// Standalone page to explore `GET /comments` and `GET /comments?postId={id}`.
class CommentsExplorerPage extends ConsumerStatefulWidget {
  const CommentsExplorerPage({super.key});

  @override
  ConsumerState<CommentsExplorerPage> createState() =>
      _CommentsExplorerPageState();
}

class _CommentsExplorerPageState extends ConsumerState<CommentsExplorerPage> {
  int? _selectedPostId = 1;
  final TextEditingController _postIdController = TextEditingController(
    text: '1',
  );

  @override
  void dispose() {
    _postIdController.dispose();
    super.dispose();
  }

  void _applyPostIdFilter() {
    final text = _postIdController.text.trim();
    if (text.isEmpty) {
      setState(() => _selectedPostId = null);
      return;
    }
    final parsed = int.tryParse(text);
    if (parsed != null && parsed > 0) {
      setState(() => _selectedPostId = parsed);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Masukkan Post ID berupa angka > 0')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final query = CommentQuery(
      postId: _selectedPostId,
      mode: CommentFetchMode.queryParam,
    );
    final commentsAsync = ref.watch(commentsViewModelProvider(query));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Comments Explorer'),
        actions: [
          IconButton(
            tooltip: 'Muat ulang',
            onPressed: () {
              ref.read(commentsViewModelProvider(query).notifier).refresh();
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _postIdController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'Filter postId (kosongkan = semua)',
                          hintText: 'Contoh: 1',
                          prefixIcon: const Icon(Icons.tag),
                          suffixIcon: _postIdController.text.isNotEmpty
                              ? IconButton(
                                  onPressed: () {
                                    _postIdController.clear();
                                    setState(() => _selectedPostId = null);
                                  },
                                  icon: const Icon(Icons.clear),
                                )
                              : null,
                        ),
                        onSubmitted: (_) => _applyPostIdFilter(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    FilledButton(
                      onPressed: _applyPostIdFilter,
                      child: const Text('Terapkan'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Endpoint: ${query.endpointLabel}',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: commentsAsync.when(
              data: (comments) {
                if (comments.isEmpty) {
                  return const Center(
                    child: Text('Tidak ada komentar ditemukan.'),
                  );
                }
                return RefreshIndicator(
                  onRefresh: () => ref
                      .read(commentsViewModelProvider(query).notifier)
                      .refresh(),
                  child: ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: comments.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) =>
                        CommentCard(comment: comments[index]),
                  ),
                );
              },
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
                              .read(commentsViewModelProvider(query).notifier)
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
