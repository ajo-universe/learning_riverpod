import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:riverpod_learning/features/comments/data/models/comment_model.dart';
import 'package:riverpod_learning/features/comments/data/repositories/comment_repository.dart';
import 'package:riverpod_learning/features/posts/data/models/post_model.dart';
import 'package:riverpod_learning/features/posts/data/models/post_request_model.dart';
import 'package:riverpod_learning/features/posts/data/repositories/post_repository.dart';
import 'package:riverpod_learning/main.dart';

class _TestPostRepository implements PostRepository {
  @override
  Future<List<PostModel>> getPosts() async => const [
        PostModel(
          id: 1,
          userId: 1,
          title: 'Contoh Post 1',
          body: 'Konten contoh post pertama',
        ),
      ];

  @override
  Future<PostModel> getPostById(int id) async => PostModel(
        id: id,
        userId: 1,
        title: 'Contoh Post $id',
        body: 'Konten contoh post $id',
      );

  @override
  Future<PostModel> createPost(CreatePostRequest request) async => PostModel(
        id: 101,
        userId: request.userId,
        title: request.title,
        body: request.body,
      );

  @override
  Future<PostModel> updatePost(int id, UpdatePostRequest request) async =>
      PostModel(
        id: id,
        userId: request.userId,
        title: request.title,
        body: request.body,
      );

  @override
  Future<PostModel> patchPost(int id, PatchPostRequest request) async =>
      PostModel(
        id: id,
        userId: request.userId ?? 1,
        title: request.title ?? 'Contoh Post $id',
        body: request.body ?? 'Konten contoh post $id',
      );

  @override
  Future<void> deletePost(int id) async {}
}

class _TestCommentRepository implements CommentRepository {
  @override
  Future<List<CommentModel>> getCommentsByPostPath(int postId) async => [
        CommentModel(
          postId: postId,
          id: 1,
          name: 'Komentar Path',
          email: 'path@test.com',
          body: 'Dari /posts/$postId/comments',
        ),
      ];

  @override
  Future<List<CommentModel>> getCommentsByQuery({int? postId}) async => [
        CommentModel(
          postId: postId ?? 1,
          id: 2,
          name: 'Komentar Query',
          email: 'query@test.com',
          body: 'Dari /comments?postId=$postId',
        ),
      ];
}

void main() {
  testWidgets('Renders Posts list and navigates to Post detail with comments',
      (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          postRepositoryProvider.overrideWithValue(_TestPostRepository()),
          commentRepositoryProvider.overrideWithValue(_TestCommentRepository()),
        ],
        child: const MyApp(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Contoh Post 1'), findsOneWidget);

    await tester.tap(find.text('Contoh Post 1'));
    await tester.pumpAndSettle();

    expect(find.text('GET /posts/1'), findsOneWidget);
    expect(find.text('Komentar Path'), findsOneWidget);

    await tester.tap(find.text('/comments?postId='));
    await tester.pumpAndSettle();

    expect(find.text('Komentar Query'), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });
}
