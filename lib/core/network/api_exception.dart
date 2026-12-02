import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_exception.freezed.dart';

/// Typed API exception for network and HTTP errors.
@freezed
sealed class ApiException with _$ApiException implements Exception {
  const ApiException._();

  const factory ApiException.network({required String message}) =
      NetworkApiException;

  const factory ApiException.timeout({required String message}) =
      TimeoutApiException;

  const factory ApiException.server({
    required int statusCode,
    required String message,
  }) = ServerApiException;

  const factory ApiException.parsing({required String message}) =
      ParsingApiException;

  const factory ApiException.unknown({required String message}) =
      UnknownApiException;

  /// Converts a [DioException] into a typed [ApiException].
  factory ApiException.fromDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const ApiException.timeout(
          message: 'Koneksi timeout. Silakan coba lagi.',
        );
      case DioExceptionType.connectionError:
        return const ApiException.network(
          message: 'Tidak dapat terhubung ke server. Periksa koneksi internet.',
        );
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode ?? 0;
        final statusMessage =
            error.response?.statusMessage ?? 'Terjadi kesalahan pada server.';
        return ApiException.server(
          statusCode: statusCode,
          message: statusMessage,
        );
      case DioExceptionType.cancel:
        return const ApiException.unknown(message: 'Permintaan dibatalkan.');
      case DioExceptionType.badCertificate:
      case DioExceptionType.unknown:
        return ApiException.unknown(
          message: error.message ?? 'Terjadi kesalahan tidak terduga.',
        );
    }
  }

  /// Human-readable error message for UI display.
  String get displayMessage => switch (this) {
        NetworkApiException(:final message) => message,
        TimeoutApiException(:final message) => message,
        ServerApiException(:final statusCode, :final message) =>
          'Error $statusCode: $message',
        ParsingApiException(:final message) => 'Gagal memproses data: $message',
        UnknownApiException(:final message) => message,
      };
}
