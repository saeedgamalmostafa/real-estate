class BaseModel<T> {
  final bool isSuccess;
  final bool hasException;
  final bool hasValidationErrors;
  final bool hasMessage;
  final int responseCode;
  final String responseMessage;
  final String? exception;
  final T? data;

  BaseModel({
    required this.isSuccess,
    required this.hasException,
    required this.hasValidationErrors,
    required this.hasMessage,
    required this.responseCode,
    required this.responseMessage,
    this.exception,
    this.data,
  });

  factory BaseModel.fromJson(
    Map<String, dynamic> json, {
    T Function(Map<String, dynamic> json)? jsonToModel,
  }) {
    final rawData = json['responseData'];

    return BaseModel(
      isSuccess: json['isSuccess'] ?? false,
      hasException: json['hasException'] ?? false,
      hasValidationErrors: json['hasValidationErrors'] ?? false,
      hasMessage: json['hasMessage'] ?? false,
      responseCode: json['responseCode'] ?? 0,
      responseMessage: json['responseMessage'] ?? '',
      exception: json['exception'],
      data: (rawData != null &&
              jsonToModel != null &&
              rawData is Map<String, dynamic>)
          ? jsonToModel(rawData)
          : null,
    );
  }
}
