import 'package:flutter/material.dart';
import '../models/balance/balance_response.dart';
import '../services/flight_service.dart';

class BalanceProvider with ChangeNotifier {
  final FlightService _flightService = FlightService();
  
  double _currentBalance = 0.0;
  bool _isLoading = false;
  String? _error;
  String _currency = 'DZD';
  
  // Static conversion rates (to be replaced by API later)
  static const double _rateDZDToEUR = 0.0069; // 1 DZD = 0.0069 EUR
  static const double _rateDZDToUSD = 0.0074; // 1 DZD = 0.0074 USD
  
  static const List<String> supportedCurrencies = ['DZD', 'EUR', 'USD'];
  
  double get currentBalance => _currentBalance;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get currency => _currency;
  
  double get convertedBalance {
    if (_currency == 'EUR') return _currentBalance * _rateDZDToEUR;
    if (_currency == 'USD') return _currentBalance * _rateDZDToUSD;
    return _currentBalance;
  }
  
  String get formattedBalance {
    final value = convertedBalance;
    final symbol = _getCurrencySymbol(_currency);
    return '${value.toStringAsFixed(2)} $symbol';
  }
  
  String _getCurrencySymbol(String code) {
    switch (code) {
      case 'EUR': return '€';
      case 'USD': return '\$';
      case 'DZD': return 'DZD';
      default: return code;
    }
  }

  void setCurrency(String newCurrency) {
    if (supportedCurrencies.contains(newCurrency)) {
      _currency = newCurrency;
      notifyListeners();
    }
  }

  void toggleCurrency() {
    if (_currency == 'DZD') {
      _currency = 'EUR';
    } else if (_currency == 'EUR') {
      _currency = 'USD';
    } else {
      _currency = 'DZD';
    }
    notifyListeners();
  }

  String convertPrice(double priceInDZD) {
    double value = priceInDZD;
    if (_currency == 'EUR') value = priceInDZD * _rateDZDToEUR;
    if (_currency == 'USD') value = priceInDZD * _rateDZDToUSD;
    
    final symbol = _getCurrencySymbol(_currency);
    return '${value.toStringAsFixed(0)} $symbol';
  }

  String convertPriceString(String priceString) {
    if (priceString.isEmpty) return priceString;
    
    // Attempt to parse "DZD 12345" or similar
    // Simple heuristic: remove non-digit characters except dot/comma
    try {
      final sanitized = priceString.replaceAll(RegExp(r'[^0-9.]'), '');
      final price = double.parse(sanitized);
      return convertPrice(price);
    } catch (e) {
      return priceString;
    }
  }
  
  /// Fetch user balance
  Future<void> fetchBalance() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      final BalanceResponse? response = await _flightService.checkBalance();
      
      if (response != null && response.success) {
        _currentBalance = response.currentSolde;
        _isLoading = false;
        notifyListeners();
      } else {
        _error = response?.error ?? 'Failed to fetch balance';
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      _error = 'Balance fetch error: $e';
      _isLoading = false;
      notifyListeners();
    }
  }
  
  /// Refresh balance (with pull-to-refresh)
  Future<void> refreshBalance() async {
    await fetchBalance();
  }
  
  /// Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }
  
  /// Reset balance
  void reset() {
    _currentBalance = 0.0;
    _error = null;
    notifyListeners();
  }
}

