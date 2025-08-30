/// A generic class that represents a result of an operation that can either be a success or a failure.
///
/// [T] is the type of the data returned in case of success.
class Result<T> {
  /// The data returned in case of success.
  final T? data;
  
  /// The error object in case of failure.
  final dynamic error;
  
  /// Indicates whether the operation was successful.
  final bool isSuccess;

  const Result._({
    this.data,
    this.error,
    required this.isSuccess,
  });

  /// Creates a success result with the given [data].
  factory Result.success(T data) => Result._(
        data: data,
        isSuccess: true,
      );

  /// Creates a failure result with the given [error].
  factory Result.failure(dynamic error) => Result._(
        error: error,
        isSuccess: false,
      );

  /// Returns the data if the result is a success, otherwise returns null.
  T? get value => isSuccess ? data : null;

  /// Returns the error if the result is a failure, otherwise returns null.
  dynamic get errorValue => isSuccess ? null : error;

  /// Executes [onSuccess] if the result is a success, or [onFailure] if it's a failure.
  R fold<R>({
    required R Function(T data) onSuccess,
    required R Function(dynamic error) onFailure,
  }) {
    if (isSuccess) {
      return onSuccess(data as T);
    } else {
      return onFailure(error);
    }
  }
}
