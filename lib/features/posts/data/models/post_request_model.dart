import 'package:freezed_annotation/freezed_annotation.dart';

part 'post_request_model.freezed.dart';
part 'post_request_model.g.dart';

/// Request payload for `POST /posts`.
@freezed
abstract class CreatePostRequest with _$CreatePostRequest {
  const factory CreatePostRequest({
    required int userId,
    required String title,
    required String body,
  }) = _CreatePostRequest;

  factory CreatePostRequest.fromJson(Map<String, dynamic> json) =>
      _$CreatePostRequestFromJson(json);
}

/// Request payload for `PUT /posts/{id}` (full replacement).
@freezed
abstract class UpdatePostRequest with _$UpdatePostRequest {
  const factory UpdatePostRequest({
    required int id,
    required int userId,
    required String title,
    required String body,
  }) = _UpdatePostRequest;

  factory UpdatePostRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdatePostRequestFromJson(json);
}

/// Request payload for `PATCH /posts/{id}` (partial update).
@freezed
abstract class PatchPostRequest with _$PatchPostRequest {
  const factory PatchPostRequest({
    @JsonKey(includeIfNull: false) int? userId,
    @JsonKey(includeIfNull: false) String? title,
    @JsonKey(includeIfNull: false) String? body,
  }) = _PatchPostRequest;

  factory PatchPostRequest.fromJson(Map<String, dynamic> json) =>
      _$PatchPostRequestFromJson(json);
}
