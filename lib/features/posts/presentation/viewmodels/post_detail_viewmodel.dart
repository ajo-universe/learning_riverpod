import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/post_model.dart';
import '../../data/models/post_request_model.dart';
import '../../data/repositories/post_repository.dart';
import 'posts_viewmodel.dart';

/// ViewModel managing a single post detail via `GET /posts/{id}`.
class PostDetailViewModel extends AsyncNotifier<PostModel> {
  PostDetailViewModel(this.postId);

  final int postId;

  @override
  Future<PostModel> build() async {
    final repository = ref.watch(postRepositoryProvider);
    // For locally created posts (id > 100) that don't exist on JSONPlaceholder,
    // fall back to the cached post in PostsViewModel if the server returns 404.
    try {
      return await repository.getPostById(postId);
    } catch (_) {
      final cached = ref
          .read(postsViewModelProvider)
          .value
          ?.posts
          .where((p) => p.id == postId)
          .firstOrNull;
      if (cached != null) return cached;
      rethrow;
    }
  }

  /// Re-fetches the post from `GET /posts/{id}`.
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return ref.read(postRepositoryProvider).getPostById(postId);
    });
  }

  /// Fully updates the post via `PUT /posts/{id}` and syncs list state.
  Future<PostModel> updatePostPut({
    required int userId,
    required String title,
    required String body,
  }) async {
    final updated = await ref.read(postRepositoryProvider).updatePost(
          postId,
          UpdatePostRequest(
            id: postId,
            userId: userId,
            title: title,
            body: body,
          ),
        );
    state = AsyncValue.data(updated);
    ref.read(postsViewModelProvider.notifier).upsertLocalPost(updated);
    return updated;
  }

  /// Partially updates the post via `PATCH /posts/{id}` and syncs list state.
  Future<PostModel> patchPost({
    int? userId,
    String? title,
    String? body,
  }) async {
    final patched = await ref.read(postRepositoryProvider).patchPost(
          postId,
          PatchPostRequest(userId: userId, title: title, body: body),
        );
    state = AsyncValue.data(patched);
    ref.read(postsViewModelProvider.notifier).upsertLocalPost(patched);
    return patched;
  }
}

/// Auto-dispose family provider for [PostDetailViewModel].
final postDetailViewModelProvider = AsyncNotifierProvider.autoDispose
    .family<PostDetailViewModel, PostModel, int>(PostDetailViewModel.new);
