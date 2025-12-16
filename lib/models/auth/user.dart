class User {
  final String username;
  final String tiersName;
  final String? trUserName;
  final String codeDevise;
  final String? email;
  final String? address;
  final String? lpays;
  final String? codePays;
  
  User({
    required this.username,
    required this.tiersName,
    this.trUserName,
    required this.codeDevise,
    this.email,
    this.address,
    this.lpays,
    this.codePays,
  });
  
  factory User.fromLoginResponse(Map<String, dynamic> json) {
    return User(
      username: json['username']?.toString() ?? '',
      tiersName: json['tiersName']?.toString() ?? '',
      trUserName: json['trUserName']?.toString(),
      codeDevise: json['codeDevise']?.toString() ?? 'DZD',
      email: json['email']?.toString(),
      address: json['address']?.toString(),
      lpays: json['lpays']?.toString(),
      codePays: json['codePays']?.toString(),
    );
  }
  
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      username: json['username']?.toString() ?? '',
      tiersName: json['tiersName']?.toString() ?? '',
      trUserName: json['trUserName']?.toString(),
      codeDevise: json['codeDevise']?.toString() ?? 'DZD',
      email: json['email']?.toString(),
      address: json['address']?.toString(),
      lpays: json['lpays']?.toString(),
      codePays: json['codePays']?.toString(),
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'tiersName': tiersName,
      'trUserName': trUserName,
      'codeDevise': codeDevise,
      'email': email,
      'address': address,
      'lpays': lpays,
      'codePays': codePays,
    };
  }
}

