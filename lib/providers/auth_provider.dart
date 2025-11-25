import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';

class AuthProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  final StorageService _storageService = StorageService();
  
  User? _user;
  bool _isLoading = false;
  String? _error;

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _user != null;

  Future<void> login(String phone, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _user = await _apiService.login(phone, password);
      await _storageService.saveToken(_user!.token);
    } catch (e) {
      _error = 'Login failed. Please check your credentials.';
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> logout() async {
    _user = null;
    await _storageService.clearToken();
    notifyListeners();
  }

  Future<void> checkAuthStatus() async {
    final token = await _storageService.getToken();
    if (token != null) {
      _user = User(token: token, phone: '');
      notifyListeners();
    }
  }
}
