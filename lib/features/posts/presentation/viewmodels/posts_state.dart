import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/models/post_model.dart';

part 'posts_state.freezed.dart';

/// Immutable presentation state for the Posts list feature.
@freezed
abstract class PostsState with _$PostsState {
  const PostsState._();

  const factory PostsState({
    @Default(<PostModel>[]) List<PostModel> posts,
    @Default('') String searchQuery,
    int? selectedUserId,
    @Default(false) bool isMutating,
  }) = _PostsState;

  /// Posts filtered by [searchQuery] and [selectedUserId].
  List<PostModel> get filteredPosts {
    final query = searchQuery.trim().toLowerCase();
    return posts.where((post) {
      final matchesUser =
          selectedUserId == null || post.userId == selectedUserId;
      if (!matchesUser) return false;
      if (query.isEmpty) return true;
      return post.title.toLowerCase().contains(query) ||
          post.body.toLowerCase().contains(query) ||
          post.id.toString() == query;
    }).toList();
  }

  /// Sorted unique user IDs present in [posts].
  List<int> get availableUserIds {
    final ids = posts.map((p) => p.userId).toSet().toList()..sort();
    return ids;
  }
}
