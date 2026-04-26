class ApiError {
  final String error;
  final List<String>? details;

  ApiError({required this.error, this.details});

  factory ApiError.fromJson(Map<String, dynamic> json) {
    return ApiError(
      error: json['error'],
      details: json['details'] != null ? List<String>.from(json['details']) : null,
    );
  }
}