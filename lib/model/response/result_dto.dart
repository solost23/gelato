class ResultDTO<T> {
  final bool success; 
  final String code; 
  final String message; 
  final T? data; 

  ResultDTO({
    required this.success, 
    required this.code, 
    required this.message, 
    this.data, 
  }); 

  factory ResultDTO.fromJson(Map<String, dynamic> json) {
    return ResultDTO(
      success: json['success'] as bool? ?? false, 
      code: json['code'] as String? ?? 'UNKNOWN', 
      message: json['message'] as String? ?? '', 
      data: json['data'] as T?,  // 允许 null
    ); 
  }

  // bool getSuccess() => success; 
  
  // String getCode() => code; 

  // String getMessage() => message; 

  // T getData() => data; 
}
