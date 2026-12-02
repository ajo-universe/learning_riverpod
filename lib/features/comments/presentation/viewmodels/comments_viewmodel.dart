import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/comment_model.dart';
import '../../data/repositories/comment_repository.dart';
import 'comment_query.dart';

/// ViewModel managing comments fetched via `/posts/{id}/comments` or `/comments?postId={id}`.
class CommentsViewModel extends AsyncNotifier<List<CommentModel>> {
  CommentsViewModel(this.query);

  final CommentQuery query;

  @override
  Future<List<CommentModel>> build() async {
    final repository = ref.watch(commentRepositoryProvider);
    return _fetch(repository);
  }

  Future<List<CommentModel>> _fetch(CommentRepository repository) {
    if (query.mode == CommentFetchMode.nestedPath && query.postId != null) {
      return repository.getCommentsByPostPath(query.postId!);
    }
    return repository.getCommentsByQuery(postId: query.postId);
  }

  /// Reloads comments from the selected endpoint.
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() {
      return _fetch(ref.read(commentRepositoryProvider));
    });
  }
}

/// Auto-dispose family provider keyed by [CommentQuery].
final commentsViewModelProvider = AsyncNotifierProvider.autoDispose
    .family<CommentsViewModel, List<CommentModel>, CommentQuery>(
      CommentsViewModel.new,
    );
