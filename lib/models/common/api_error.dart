class ApiError {
  final String code;
  final String message;
  final bool success;
  
  ApiError({
    required this.code,
    required this.message,
    this.success = false,
  });
  
  factory ApiError.fromJson(Map<String, dynamic> json) {
    return ApiError(
      code: json['code']?.toString() ?? '',
      message: json['message']?.toString() ?? 'Unknown error',
      success: json['success'] ?? false,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'message': message,
      'success': success,
    };
  }
  
  @override
  String toString() => message;
}

