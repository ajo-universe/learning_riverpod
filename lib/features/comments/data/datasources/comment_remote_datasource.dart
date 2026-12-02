import 'package:dio/dio.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/network/dio_client.dart';
import '../models/comment_model.dart';

/// Remote data source contract for JSONPlaceholder comments endpoints.
abstract interface class CommentRemoteDataSource {
  /// `GET /posts/{postId}/comments`
  Future<List<CommentModel>> getCommentsByPostPath(int postId);

  /// `GET /comments?postId={postId}` (or all `/comments` if [postId] is null)
  Future<List<CommentModel>> getCommentsByQuery({int? postId});
}

/// Dio-backed implementation of [CommentRemoteDataSource].
class CommentRemoteDataSourceImpl implements CommentRemoteDataSource {
  CommentRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<List<CommentModel>> getCommentsByPostPath(int postId) async {
    return _fetchComments(path: ApiEndpoints.postComments(postId));
  }

  @override
  Future<List<CommentModel>> getCommentsByQuery({int? postId}) async {
    return _fetchComments(
      path: ApiEndpoints.comments,
      queryParameters: postId != null ? {'postId': postId} : null,
    );
  }

  Future<List<CommentModel>> _fetchComments({
    required String path,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get<List<dynamic>>(
        path,
        queryParameters: queryParameters,
      );
      final data = response.data ?? const [];
      return data
          .map(
            (item) =>
                CommentModel.fromJson(Map<String, dynamic>.from(item as Map)),
          )
          .toList();
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    } on FormatException catch (e) {
      throw ApiException.parsing(message: e.message);
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException.unknown(message: e.toString());
    }
  }
}
