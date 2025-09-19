import 'dart:io';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;

/// A data class to hold the result of a download operation.
class DownloadResult {
  final File? file;
  final String? errorMessage;
  final bool wasCancelled;

  DownloadResult({
    this.file,
    this.errorMessage,
    this.wasCancelled = false,
  });

  bool get isSuccess => file != null;
}

/// A dedicated service for handling file downloads.
/// This enhanced version includes cancellation support and more robust error handling.
class DownloadService {
  final Dio _dio;

  // Singleton pattern to ensure a single instance of Dio is used.
  DownloadService._privateConstructor() : _dio = Dio();
  static final DownloadService _instance = DownloadService._privateConstructor();
  factory DownloadService() {
    return _instance;
  }

  /// Downloads a file from the given [url] and saves it to local storage.
  ///
  /// The [onReceiveProgress] callback provides live updates on the download progress.
  /// A [CancelToken] can be passed to cancel the download prematurely.
  ///
  /// Returns a [DownloadResult] object containing the outcome.
  Future<DownloadResult> downloadMedia({
    required String url,
    required Function(double progress) onReceiveProgress,
    CancelToken? cancelToken, // Enhancement 1: Add CancelToken for cancellation
  }) async {
    try {
      // Enhancement 2: Use a more appropriate directory for temporary/cached files.
      // `getTemporaryDirectory` is better for files that can be redownloaded.
      final Directory tempDir = await getTemporaryDirectory();

      // Enhancement 3: Create a unique filename to avoid conflicts.
      // This prevents issues if you download 'file.jpg' from two different URLs.
      final String fileName = '${DateTime.now().millisecondsSinceEpoch}_${path.basename(url)}';
      final String savePath = path.join(tempDir.path, fileName);

      // Download the file using Dio, passing the cancelToken.
      await _dio.download(
        url,
        savePath,
        onReceiveProgress: (received, total) {
          if (total > 0) {
            final double progress = received / total;
            onReceiveProgress(progress);
          }
        },
        cancelToken: cancelToken, // Pass the token to Dio
      );

      // On success, return the File object.
      return DownloadResult(file: File(savePath));

    } on DioException catch (e) {
      // Enhancement 4: Differentiate between cancellation and other errors.
      if (e.type == DioExceptionType.cancel) {
        print('DownloadService: Download was cancelled.');
        return DownloadResult(wasCancelled: true);
      }

      // Provide more specific error feedback.
      print('DownloadService DioException: ${e.message}');
      return DownloadResult(errorMessage: 'Download failed. Please check your connection and the URL.');

    } catch (e) {
      // Handle other unexpected errors.
      print('DownloadService Generic Error: $e');
      return DownloadResult(errorMessage: 'An unexpected error occurred during download.');
    }
  }
}
