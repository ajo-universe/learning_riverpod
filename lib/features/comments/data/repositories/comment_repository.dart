import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/dio_client.dart';
import '../datasources/comment_remote_datasource.dart';
import '../models/comment_model.dart';

/// Repository contract for fetching comments.
abstract interface class CommentRepository {
  Future<List<CommentModel>> getCommentsByPostPath(int postId);
  Future<List<CommentModel>> getCommentsByQuery({int? postId});
}

/// Default [CommentRepository] backed by [CommentRemoteDataSource].
class CommentRepositoryImpl implements CommentRepository {
  CommentRepositoryImpl(this._remoteDataSource);

  final CommentRemoteDataSource _remoteDataSource;

  @override
  Future<List<CommentModel>> getCommentsByPostPath(int postId) =>
      _remoteDataSource.getCommentsByPostPath(postId);

  @override
  Future<List<CommentModel>> getCommentsByQuery({int? postId}) =>
      _remoteDataSource.getCommentsByQuery(postId: postId);
}

/// Riverpod provider for [CommentRemoteDataSource].
final commentRemoteDataSourceProvider = Provider<CommentRemoteDataSource>((
  ref,
) {
  final dio = ref.watch(dioProvider);
  return CommentRemoteDataSourceImpl(dio);
});

/// Riverpod provider for [CommentRepository].
final commentRepositoryProvider = Provider<CommentRepository>((ref) {
  final remoteDataSource = ref.watch(commentRemoteDataSourceProvider);
  return CommentRepositoryImpl(remoteDataSource);
});
