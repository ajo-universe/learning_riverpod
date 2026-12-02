import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/post_model.dart';
import '../../data/models/post_request_model.dart';
import '../../data/repositories/post_repository.dart';
import 'posts_state.dart';

/// ViewModel managing the list of posts and CRUD mutations (`GET`, `POST`, `PUT`, `PATCH`, `DELETE`).
class PostsViewModel extends AsyncNotifier<PostsState> {
  @override
  Future<PostsState> build() async {
    final repository = ref.watch(postRepositoryProvider);
    final posts = await repository.getPosts();
    return PostsState(posts: posts);
  }

  /// Reloads posts from `GET /posts`.
  Future<void> refresh() async {
    final current = state.value;
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final posts = await ref.read(postRepositoryProvider).getPosts();
      return (current ?? const PostsState()).copyWith(
        posts: posts,
        isMutating: false,
      );
    });
  }

  void setSearchQuery(String query) {
    final current = state.value;
    if (current == null) return;
    state = AsyncValue.data(current.copyWith(searchQuery: query));
  }

  void setUserFilter(int? userId) {
    final current = state.value;
    if (current == null) return;
    state = AsyncValue.data(current.copyWith(selectedUserId: userId));
  }

  /// Creates a new post via `POST /posts` and prepends it to local state.
  Future<PostModel> createPost({
    required int userId,
    required String title,
    required String body,
  }) async {
    final current = state.value ?? const PostsState();
    state = AsyncValue.data(current.copyWith(isMutating: true));

    try {
      final created = await ref.read(postRepositoryProvider).createPost(
            CreatePostRequest(userId: userId, title: title, body: body),
          );

      // JSONPlaceholder always returns id=101 on POST; ensure unique local key if repeated.
      final existingIds = current.posts.map((p) => p.id).toSet();
      final resolvedPost = existingIds.contains(created.id)
          ? created.copyWith(
              id: existingIds.isEmpty
                  ? 101
                  : (existingIds.reduce((a, b) => a > b ? a : b) + 1),
            )
          : created;

      state = AsyncValue.data(
        current.copyWith(
          posts: [resolvedPost, ...current.posts],
          isMutating: false,
        ),
      );
      return resolvedPost;
    } catch (e) {
      state = AsyncValue.data(current.copyWith(isMutating: false));
      rethrow;
    }
  }

  /// Fully updates a post via `PUT /posts/{id}`.
  Future<PostModel> updatePostPut({
    required int id,
    required int userId,
    required String title,
    required String body,
  }) async {
    final current = state.value ?? const PostsState();
    state = AsyncValue.data(current.copyWith(isMutating: true));

    try {
      final updated = await ref.read(postRepositoryProvider).updatePost(
            id,
            UpdatePostRequest(
              id: id,
              userId: userId,
              title: title,
              body: body,
            ),
          );
      _replacePostInState(current, updated);
      return updated;
    } catch (e) {
      state = AsyncValue.data(current.copyWith(isMutating: false));
      rethrow;
    }
  }

  /// Partially updates a post via `PATCH /posts/{id}`.
  Future<PostModel> patchPost({
    required int id,
    int? userId,
    String? title,
    String? body,
  }) async {
    final current = state.value ?? const PostsState();
    state = AsyncValue.data(current.copyWith(isMutating: true));

    try {
      final patched = await ref.read(postRepositoryProvider).patchPost(
            id,
            PatchPostRequest(userId: userId, title: title, body: body),
          );
      _replacePostInState(current, patched);
      return patched;
    } catch (e) {
      state = AsyncValue.data(current.copyWith(isMutating: false));
      rethrow;
    }
  }

  /// Deletes a post via `DELETE /posts/{id}` and removes it from local state.
  Future<void> deletePost(int id) async {
    final current = state.value ?? const PostsState();
    state = AsyncValue.data(current.copyWith(isMutating: true));

    try {
      await ref.read(postRepositoryProvider).deletePost(id);
      state = AsyncValue.data(
        current.copyWith(
          posts: current.posts.where((p) => p.id != id).toList(),
          isMutating: false,
        ),
      );
    } catch (e) {
      state = AsyncValue.data(current.copyWith(isMutating: false));
      rethrow;
    }
  }

  /// Updates or inserts a post in local list state (used to sync from detail view).
  void upsertLocalPost(PostModel post) {
    final current = state.value;
    if (current == null) return;
    _replacePostInState(current, post);
  }

  void _replacePostInState(PostsState current, PostModel updated) {
    final index = current.posts.indexWhere((p) => p.id == updated.id);
    final updatedList = [...current.posts];
    if (index >= 0) {
      updatedList[index] = updated;
    } else {
      updatedList.insert(0, updated);
    }
    state = AsyncValue.data(
      current.copyWith(posts: updatedList, isMutating: false),
    );
  }
}

/// Riverpod provider for [PostsViewModel].
final postsViewModelProvider =
    AsyncNotifierProvider<PostsViewModel, PostsState>(PostsViewModel.new);
