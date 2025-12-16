class LoginRequest {
  final String username;
  final String password;
  final String accountCode;
  
  LoginRequest({
    required this.username,
    required this.password,
    required this.accountCode,
  });
  
  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'password': password,
      'accountCode': accountCode,
    };
  }
}

