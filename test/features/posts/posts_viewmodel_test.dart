import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:riverpod_learning/features/posts/data/models/post_model.dart';
import 'package:riverpod_learning/features/posts/data/models/post_request_model.dart';
import 'package:riverpod_learning/features/posts/data/repositories/post_repository.dart';
import 'package:riverpod_learning/features/posts/presentation/viewmodels/post_detail_viewmodel.dart';
import 'package:riverpod_learning/features/posts/presentation/viewmodels/posts_viewmodel.dart';

class FakePostRepository implements PostRepository {
  FakePostRepository(this.seedPosts);

  final List<PostModel> seedPosts;
  int? lastPatchedId;
  PatchPostRequest? lastPatchRequest;
  int? lastPutId;
  UpdatePostRequest? lastPutRequest;
  int? lastDeletedId;

  @override
  Future<List<PostModel>> getPosts() async => List.of(seedPosts);

  @override
  Future<PostModel> getPostById(int id) async {
    return seedPosts.firstWhere((p) => p.id == id);
  }

  @override
  Future<PostModel> createPost(CreatePostRequest request) async {
    return PostModel(
      id: 101,
      userId: request.userId,
      title: request.title,
      body: request.body,
    );
  }

  @override
  Future<PostModel> updatePost(int id, UpdatePostRequest request) async {
    lastPutId = id;
    lastPutRequest = request;
    return PostModel(
      id: id,
      userId: request.userId,
      title: request.title,
      body: request.body,
    );
  }

  @override
  Future<PostModel> patchPost(int id, PatchPostRequest request) async {
    lastPatchedId = id;
    lastPatchRequest = request;
    final existing = seedPosts.firstWhere((p) => p.id == id);
    return existing.copyWith(
      userId: request.userId ?? existing.userId,
      title: request.title ?? existing.title,
      body: request.body ?? existing.body,
    );
  }

  @override
  Future<void> deletePost(int id) async {
    lastDeletedId = id;
  }
}

void main() {
  final seedPosts = [
    const PostModel(
      id: 1,
      userId: 1,
      title: 'Post Pertama',
      body: 'Isi post pertama',
    ),
    const PostModel(
      id: 2,
      userId: 2,
      title: 'Post Kedua',
      body: 'Isi post kedua',
    ),
  ];

  test('PatchPostRequest.toJson omits null fields', () {
    const request = PatchPostRequest(title: 'Judul Baru');
    expect(request.toJson(), {'title': 'Judul Baru'});
  });

  test('PostsViewModel handles GET, filter, POST, PUT, PATCH, DELETE',
      () async {
    final fakeRepo = FakePostRepository(seedPosts);
    final container = ProviderContainer(
      overrides: [
        postRepositoryProvider.overrideWithValue(fakeRepo),
      ],
    );
    addTearDown(container.dispose);

    // GET /posts
    final initialState = await container.read(postsViewModelProvider.future);
    expect(initialState.posts, hasLength(2));
    expect(initialState.availableUserIds, [1, 2]);

    // Filter by searchQuery and userId
    final notifier = container.read(postsViewModelProvider.notifier);
    notifier.setSearchQuery('pertama');
    expect(
      container.read(postsViewModelProvider).value!.filteredPosts,
      [seedPosts[0]],
    );
    notifier.setSearchQuery('');
    notifier.setUserFilter(2);
    expect(
      container.read(postsViewModelProvider).value!.filteredPosts,
      [seedPosts[1]],
    );
    notifier.setUserFilter(null);

    // POST /posts
    final created = await notifier.createPost(
      userId: 1,
      title: 'Post Baru',
      body: 'Body baru',
    );
    expect(created.id, 101);
    expect(
      container.read(postsViewModelProvider).value!.posts.first.title,
      'Post Baru',
    );

    // Creating a second post resolves unique local id when server returns 101
    final createdSecond = await notifier.createPost(
      userId: 1,
      title: 'Post Baru 2',
      body: 'Body baru 2',
    );
    expect(createdSecond.id, 102);

    // PUT /posts/1
    await notifier.updatePostPut(
      id: 1,
      userId: 1,
      title: 'Post 1 Updated PUT',
      body: 'Body 1 Updated PUT',
    );
    expect(fakeRepo.lastPutId, 1);
    expect(
      container
          .read(postsViewModelProvider)
          .value!
          .posts
          .firstWhere((p) => p.id == 1)
          .title,
      'Post 1 Updated PUT',
    );

    // PATCH /posts/2
    await notifier.patchPost(id: 2, title: 'Post 2 Patched');
    expect(fakeRepo.lastPatchedId, 2);
    expect(fakeRepo.lastPatchRequest?.body, isNull);
    final patched = container
        .read(postsViewModelProvider)
        .value!
        .posts
        .firstWhere((p) => p.id == 2);
    expect(patched.title, 'Post 2 Patched');
    expect(patched.body, 'Isi post kedua');

    // DELETE /posts/1
    await notifier.deletePost(1);
    expect(fakeRepo.lastDeletedId, 1);
    expect(
      container
          .read(postsViewModelProvider)
          .value!
          .posts
          .any((p) => p.id == 1),
      isFalse,
    );
  });

  test('PostDetailViewModel fetches single post and syncs PATCH with list',
      () async {
    final fakeRepo = FakePostRepository(seedPosts);
    final container = ProviderContainer(
      overrides: [
        postRepositoryProvider.overrideWithValue(fakeRepo),
      ],
    );
    addTearDown(container.dispose);

    await container.read(postsViewModelProvider.future);
    final detail = await container.read(postDetailViewModelProvider(1).future);
    expect(detail.id, 1);
    expect(detail.title, 'Post Pertama');

    await container
        .read(postDetailViewModelProvider(1).notifier)
        .patchPost(title: 'Patched From Detail');

    expect(
      container.read(postDetailViewModelProvider(1)).value?.title,
      'Patched From Detail',
    );
    expect(
      container
          .read(postsViewModelProvider)
          .value!
          .posts
          .firstWhere((p) => p.id == 1)
          .title,
      'Patched From Detail',
    );
  });
}
