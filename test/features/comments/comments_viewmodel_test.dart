import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:riverpod_learning/features/comments/data/models/comment_model.dart';
import 'package:riverpod_learning/features/comments/data/repositories/comment_repository.dart';
import 'package:riverpod_learning/features/comments/presentation/viewmodels/comment_query.dart';
import 'package:riverpod_learning/features/comments/presentation/viewmodels/comments_viewmodel.dart';

class FakeCommentRepository implements CommentRepository {
  int? calledPathPostId;
  int? calledQueryPostId;
  bool queryCalled = false;

  @override
  Future<List<CommentModel>> getCommentsByPostPath(int postId) async {
    calledPathPostId = postId;
    return [
      CommentModel(
        postId: postId,
        id: 10,
        name: 'Path Commenter',
        email: 'path@example.com',
        body: 'Fetched via /posts/$postId/comments',
      ),
    ];
  }

  @override
  Future<List<CommentModel>> getCommentsByQuery({int? postId}) async {
    queryCalled = true;
    calledQueryPostId = postId;
    return [
      CommentModel(
        postId: postId ?? 1,
        id: 20,
        name: 'Query Commenter',
        email: 'query@example.com',
        body: 'Fetched via /comments?postId=$postId',
      ),
    ];
  }
}

void main() {
  test('CommentsViewModel calls /posts/:id/comments in nestedPath mode',
      () async {
    final fakeRepo = FakeCommentRepository();
    final container = ProviderContainer(
      overrides: [
        commentRepositoryProvider.overrideWithValue(fakeRepo),
      ],
    );
    addTearDown(container.dispose);

    const query = CommentQuery(postId: 1, mode: CommentFetchMode.nestedPath);
    final comments =
        await container.read(commentsViewModelProvider(query).future);

    expect(fakeRepo.calledPathPostId, 1);
    expect(fakeRepo.queryCalled, isFalse);
    expect(comments.single.name, 'Path Commenter');
    expect(query.endpointLabel, 'GET /posts/1/comments');
  });

  test('CommentsViewModel calls /comments?postId=:id in queryParam mode',
      () async {
    final fakeRepo = FakeCommentRepository();
    final container = ProviderContainer(
      overrides: [
        commentRepositoryProvider.overrideWithValue(fakeRepo),
      ],
    );
    addTearDown(container.dispose);

    const query = CommentQuery(postId: 3, mode: CommentFetchMode.queryParam);
    final comments =
        await container.read(commentsViewModelProvider(query).future);

    expect(fakeRepo.queryCalled, isTrue);
    expect(fakeRepo.calledQueryPostId, 3);
    expect(comments.single.name, 'Query Commenter');
    expect(query.endpointLabel, 'GET /comments?postId=3');
  });
}
