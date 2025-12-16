class BalanceResponse {
  final bool success;
  final String error;
  final double currentSolde;
  final List<double> mntSoldeTiers;
  
  BalanceResponse({
    required this.success,
    required this.error,
    required this.currentSolde,
    required this.mntSoldeTiers,
  });
  
  factory BalanceResponse.fromJson(Map<String, dynamic> json) {
    return BalanceResponse(
      success: json['success'] ?? false,
      error: json['error']?.toString() ?? '',
      currentSolde: (json['currentSolde'] ?? 0).toDouble(),
      mntSoldeTiers: (json['mntSoldeTiers'] as List<dynamic>?)
              ?.map((e) => (e as num).toDouble())
              .toList() ??
          [],
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'error': error,
      'currentSolde': currentSolde,
      'mntSoldeTiers': mntSoldeTiers,
    };
  }
}

