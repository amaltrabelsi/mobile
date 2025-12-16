class LoginResponse {
  final String? token;
  final String? codeDevise;
  final String? tiersName;
  final String? trUserName;
  final String? address;
  final String? email;
  final String? username;
  final String? lpays;
  final String? codePays;
  final String? message;
  
  LoginResponse({
    this.token,
    this.codeDevise,
    this.tiersName,
    this.trUserName,
    this.address,
    this.email,
    this.username,
    this.lpays,
    this.codePays,
    this.message,
  });
  
  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      token: json['token']?.toString(),
      codeDevise: json['codeDevise']?.toString(),
      tiersName: json['tiersName']?.toString(),
      trUserName: json['trUserName']?.toString(),
      address: json['address']?.toString(),
      email: json['email']?.toString(),
      username: json['username']?.toString(),
      lpays: json['lpays']?.toString(),
      codePays: json['codePays']?.toString(),
      message: json['message']?.toString(),
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'codeDevise': codeDevise,
      'tiersName': tiersName,
      'trUserName': trUserName,
      'address': address,
      'email': email,
      'username': username,
      'lpays': lpays,
      'codePays': codePays,
      'message': message,
    };
  }
  
  bool get isSuccess => token != null && token!.isNotEmpty;
}

