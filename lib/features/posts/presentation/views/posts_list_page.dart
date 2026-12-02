import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_exception.dart';
import '../../data/models/post_model.dart';
import '../viewmodels/posts_viewmodel.dart';
import 'post_detail_page.dart';
import 'widgets/post_card.dart';
import 'widgets/post_form_dialog.dart';

/// Main page listing posts (`GET /posts`) with search, filter, and CRUD actions.
class PostsListPage extends ConsumerStatefulWidget {
  const PostsListPage({super.key});

  @override
  ConsumerState<PostsListPage> createState() => _PostsListPageState();
}

class _PostsListPageState extends ConsumerState<PostsListPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _handleCreatePost() async {
    final result = await PostFormDialog.show(
      context,
      mode: PostFormMode.create,
    );
    if (result == null || !mounted) return;

    try {
      final created =
          await ref.read(postsViewModelProvider.notifier).createPost(
                userId: result.userId ?? 1,
                title: result.title ?? '',
                body: result.body ?? '',
              );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('POST /posts berhasil (ID #${created.id}).')),
      );
    } catch (e) {
      if (!mounted) return;
      _showError(e);
    }
  }

  Future<void> _handlePutPost(PostModel post) async {
    final result = await PostFormDialog.show(
      context,
      mode: PostFormMode.put,
      initialPost: post,
    );
    if (result == null || !mounted) return;

    try {
      await ref.read(postsViewModelProvider.notifier).updatePostPut(
            id: post.id,
            userId: result.userId ?? post.userId,
            title: result.title ?? post.title,
            body: result.body ?? post.body,
          );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('PUT /posts/${post.id} berhasil.')),
      );
    } catch (e) {
      if (!mounted) return;
      _showError(e);
    }
  }

  Future<void> _handlePatchPost(PostModel post) async {
    final result = await PostFormDialog.show(
      context,
      mode: PostFormMode.patch,
      initialPost: post,
    );
    if (result == null || !mounted) return;

    try {
      await ref.read(postsViewModelProvider.notifier).patchPost(
            id: post.id,
            title: result.title,
            body: result.body,
          );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('PATCH /posts/${post.id} berhasil.')),
      );
    } catch (e) {
      if (!mounted) return;
      _showError(e);
    }
  }

  Future<void> _handleDeletePost(PostModel post) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Post?'),
        content: Text(
          'Hapus post #${post.id} ("${post.title}") via DELETE /posts/${post.id}?',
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

    try {
      await ref.read(postsViewModelProvider.notifier).deletePost(post.id);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('DELETE /posts/${post.id} berhasil.')),
      );
    } catch (e) {
      if (!mounted) return;
      _showError(e);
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
    final postsAsync = ref.watch(postsViewModelProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('JSONPlaceholder Posts'),
        actions: [
          IconButton(
            tooltip: 'Muat ulang',
            onPressed: () {
              ref.read(postsViewModelProvider.notifier).refresh();
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _handleCreatePost,
        icon: const Icon(Icons.add),
        label: const Text('Buat Post'),
      ),
      body: postsAsync.when(
        data: (postsState) {
          final filtered = postsState.filteredPosts;
          return Column(
            children: [
              if (postsState.isMutating)
                const LinearProgressIndicator(minHeight: 3),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Column(
                  children: [
                    TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Cari judul, isi, atau ID post...',
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon: postsState.searchQuery.isNotEmpty
                            ? IconButton(
                                onPressed: () {
                                  _searchController.clear();
                                  ref
                                      .read(postsViewModelProvider.notifier)
                                      .setSearchQuery('');
                                },
                                icon: const Icon(Icons.clear),
                              )
                            : null,
                      ),
                      onChanged: (value) {
                        ref
                            .read(postsViewModelProvider.notifier)
                            .setSearchQuery(value);
                      },
                    ),
                    if (postsState.availableUserIds.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 36,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: FilterChip(
                                label: const Text('Semua User'),
                                selected: postsState.selectedUserId == null,
                                onSelected: (_) {
                                  ref
                                      .read(postsViewModelProvider.notifier)
                                      .setUserFilter(null);
                                },
                              ),
                            ),
                            ...postsState.availableUserIds.map(
                              (userId) => Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: FilterChip(
                                  label: Text('User $userId'),
                                  selected: postsState.selectedUserId == userId,
                                  onSelected: (_) {
                                    ref
                                        .read(postsViewModelProvider.notifier)
                                        .setUserFilter(
                                          postsState.selectedUserId == userId
                                              ? null
                                              : userId,
                                        );
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Expanded(
                child: filtered.isEmpty
                    ? const Center(
                        child: Text('Tidak ada post yang cocok.'),
                      )
                    : RefreshIndicator(
                        onRefresh: () =>
                            ref.read(postsViewModelProvider.notifier).refresh(),
                        child: ListView.separated(
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
                          itemCount: filtered.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final post = filtered[index];
                            return PostCard(
                              post: post,
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) =>
                                        PostDetailPage(postId: post.id),
                                  ),
                                );
                              },
                              onEditPut: () => _handlePutPost(post),
                              onEditPatch: () => _handlePatchPost(post),
                              onDelete: () => _handleDeletePost(post),
                            );
                          },
                        ),
                      ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) {
          final message =
              error is ApiException ? error.displayMessage : error.toString();
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(message, textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: () {
                      ref.read(postsViewModelProvider.notifier).refresh();
                    },
                    child: const Text('Coba Lagi'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
