import 'package:dio/dio.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/network/dio_client.dart';
import '../models/post_model.dart';
import '../models/post_request_model.dart';

/// Remote data source contract for JSONPlaceholder `/posts` endpoints.
abstract interface class PostRemoteDataSource {
  /// `GET /posts`
  Future<List<PostModel>> getPosts();

  /// `GET /posts/{id}`
  Future<PostModel> getPostById(int id);

  /// `POST /posts`
  Future<PostModel> createPost(CreatePostRequest request);

  /// `PUT /posts/{id}`
  Future<PostModel> updatePost(int id, UpdatePostRequest request);

  /// `PATCH /posts/{id}`
  Future<PostModel> patchPost(int id, PatchPostRequest request);

  /// `DELETE /posts/{id}`
  Future<void> deletePost(int id);
}

/// Dio-backed implementation of [PostRemoteDataSource].
class PostRemoteDataSourceImpl implements PostRemoteDataSource {
  PostRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<List<PostModel>> getPosts() async {
    try {
      final response = await _dio.get<List<dynamic>>(ApiEndpoints.posts);
      final data = response.data ?? const [];
      return data
          .map((item) => PostModel.fromJson(Map<String, dynamic>.from(item as Map)))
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

  @override
  Future<PostModel> getPostById(int id) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        ApiEndpoints.postById(id),
      );
      final data = response.data;
      if (data == null) {
        throw const ApiException.parsing(message: 'Respons post kosong.');
      }
      return PostModel.fromJson(data);
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    } on FormatException catch (e) {
      throw ApiException.parsing(message: e.message);
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException.unknown(message: e.toString());
    }
  }

  @override
  Future<PostModel> createPost(CreatePostRequest request) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        ApiEndpoints.posts,
        data: request.toJson(),
      );
      final data = response.data;
      if (data == null) {
        throw const ApiException.parsing(message: 'Respons create post kosong.');
      }
      return PostModel.fromJson(data);
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException.unknown(message: e.toString());
    }
  }

  @override
  Future<PostModel> updatePost(int id, UpdatePostRequest request) async {
    try {
      final response = await _dio.put<Map<String, dynamic>>(
        ApiEndpoints.postById(id),
        data: request.toJson(),
      );
      final data = response.data;
      if (data == null) {
        throw const ApiException.parsing(message: 'Respons PUT post kosong.');
      }
      return PostModel.fromJson(data);
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException.unknown(message: e.toString());
    }
  }

  @override
  Future<PostModel> patchPost(int id, PatchPostRequest request) async {
    try {
      final response = await _dio.patch<Map<String, dynamic>>(
        ApiEndpoints.postById(id),
        data: request.toJson(),
      );
      final data = response.data;
      if (data == null) {
        throw const ApiException.parsing(message: 'Respons PATCH post kosong.');
      }
      return PostModel.fromJson(data);
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException.unknown(message: e.toString());
    }
  }

  @override
  Future<void> deletePost(int id) async {
    try {
      await _dio.delete<void>(ApiEndpoints.postById(id));
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException.unknown(message: e.toString());
    }
  }
}
