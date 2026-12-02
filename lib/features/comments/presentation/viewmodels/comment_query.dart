import 'package:freezed_annotation/freezed_annotation.dart';

part 'comment_query.freezed.dart';

/// Selects which JSONPlaceholder comments endpoint to call.
enum CommentFetchMode {
  /// Calls `GET /posts/{postId}/comments`
  nestedPath,

  /// Calls `GET /comments?postId={postId}` (or `GET /comments` when postId is null)
  queryParam,
}

/// Immutable query key for [commentsViewModelProvider].
@freezed
abstract class CommentQuery with _$CommentQuery {
  const CommentQuery._();

  const factory CommentQuery({
    int? postId,
    @Default(CommentFetchMode.nestedPath) CommentFetchMode mode,
  }) = _CommentQuery;

  /// Endpoint description label for debugging and UI transparency.
  String get endpointLabel {
    return switch (mode) {
      CommentFetchMode.nestedPath when postId != null =>
        'GET /posts/$postId/comments',
      CommentFetchMode.nestedPath => 'GET /comments',
      CommentFetchMode.queryParam when postId != null =>
        'GET /comments?postId=$postId',
      CommentFetchMode.queryParam => 'GET /comments',
    };
  }
}
