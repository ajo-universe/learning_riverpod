import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/dio_client.dart';
import '../datasources/post_remote_datasource.dart';
import '../models/post_model.dart';
import '../models/post_request_model.dart';

/// Repository contract for managing posts.
abstract interface class PostRepository {
  Future<List<PostModel>> getPosts();
  Future<PostModel> getPostById(int id);
  Future<PostModel> createPost(CreatePostRequest request);
  Future<PostModel> updatePost(int id, UpdatePostRequest request);
  Future<PostModel> patchPost(int id, PatchPostRequest request);
  Future<void> deletePost(int id);
}

/// Default [PostRepository] backed by [PostRemoteDataSource].
class PostRepositoryImpl implements PostRepository {
  PostRepositoryImpl(this._remoteDataSource);

  final PostRemoteDataSource _remoteDataSource;

  @override
  Future<List<PostModel>> getPosts() => _remoteDataSource.getPosts();

  @override
  Future<PostModel> getPostById(int id) => _remoteDataSource.getPostById(id);

  @override
  Future<PostModel> createPost(CreatePostRequest request) =>
      _remoteDataSource.createPost(request);

  @override
  Future<PostModel> updatePost(int id, UpdatePostRequest request) =>
      _remoteDataSource.updatePost(id, request);

  @override
  Future<PostModel> patchPost(int id, PatchPostRequest request) =>
      _remoteDataSource.patchPost(id, request);

  @override
  Future<void> deletePost(int id) => _remoteDataSource.deletePost(id);
}

/// Riverpod provider for [PostRemoteDataSource].
final postRemoteDataSourceProvider = Provider<PostRemoteDataSource>((ref) {
  final dio = ref.watch(dioProvider);
  return PostRemoteDataSourceImpl(dio);
});

/// Riverpod provider for [PostRepository].
final postRepositoryProvider = Provider<PostRepository>((ref) {
  final remoteDataSource = ref.watch(postRemoteDataSourceProvider);
  return PostRepositoryImpl(remoteDataSource);
});
