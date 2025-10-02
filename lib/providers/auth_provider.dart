import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import '../services/auth_service.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService;
  final SharedPreferences _prefs;

  AuthProvider(this._authService, this._prefs) {
    _loadUserFromStorage();
  }

  User? _user;
  String? _token;
  bool _isLoading = false;
  String? _error;

  // Getters
  User? get user => _user;
  String? get token => _token;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _token != null && _user != null;

  // Load user data from local storage
  void _loadUserFromStorage() {
    _token = _prefs.getString('token');
    final userJson = _prefs.getString('user');
    if (userJson != null) {
      try {
        _user = User.fromJson({
          'id': _prefs.getString('user_id') ?? '',
          'username': _prefs.getString('username') ?? '',
          'email': _prefs.getString('email') ?? '',
          'avatar': _prefs.getString('avatar'),
        });
      } catch (e) {
        _clearStorage();
      }
    }
    notifyListeners();
  }

  // Save user data to local storage
  void _saveToStorage() {
    if (_token != null) {
      _prefs.setString('token', _token!);
    }
    if (_user != null) {
      _prefs.setString('user_id', _user!.id);
      _prefs.setString('username', _user!.username);
      _prefs.setString('email', _user!.email);
      if (_user!.avatar != null) {
        _prefs.setString('avatar', _user!.avatar!);
      }
    }
  }

  // Clear local storage
  void _clearStorage() {
    _prefs.remove('token');
    _prefs.remove('user_id');
    _prefs.remove('username');
    _prefs.remove('email');
    _prefs.remove('avatar');
  }

  // Sign in
  Future<bool> signIn({
    required String username,
    required String password,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final result = await _authService.signIn(
        username: username,
        password: password,
      );

      if (result['success']) {
        _token = result['token'];
        _user = User.fromJson(result['user']);
        _saveToStorage();
        notifyListeners();
        return true;
      } else {
        _setError(result['error']);
        return false;
      }
    } catch (e) {
      _setError('Network error: ${e.toString()}');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Sign up
  Future<bool> signUp({
    required String username,
    required String email,
    required String password,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final result = await _authService.signUp(
        username: username,
        email: email,
        password: password,
      );

      if (result['success']) {
        return true;
      } else {
        _setError(result['error']);
        return false;
      }
    } catch (e) {
      _setError('Network error: ${e.toString()}');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Get current user
  Future<void> getCurrentUser() async {
    if (_token == null) return;

    try {
      final result = await _authService.getCurrentUser(_token!);
      if (result['success']) {
        _user = result['user'];
        _saveToStorage();
        notifyListeners();
      }
    } catch (e) {
      // Handle error silently or log it
    }
  }

  // Update profile
  Future<bool> updateProfile({
    String? username,
    String? email,
  }) async {
    if (_token == null) return false;

    _setLoading(true);
    _clearError();

    try {
      final result = await _authService.updateProfile(
        token: _token!,
        username: username,
        email: email,
      );

      if (result['success']) {
        _user = result['user'];
        _saveToStorage();
        notifyListeners();
        return true;
      } else {
        _setError(result['error']);
        return false;
      }
    } catch (e) {
      _setError('Network error: ${e.toString()}');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Upload avatar
  Future<bool> uploadAvatar(String avatarUrl) async {
    if (_token == null) return false;

    _setLoading(true);
    _clearError();

    try {
      final result = await _authService.uploadAvatar(
        token: _token!,
        avatarUrl: avatarUrl,
      );

      if (result['success']) {
        _user = result['user'];
        _saveToStorage();
        notifyListeners();
        return true;
      } else {
        _setError(result['error']);
        return false;
      }
    } catch (e) {
      _setError('Network error: ${e.toString()}');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Sign out
  void signOut() {
    _user = null;
    _token = null;
    _clearStorage();
    notifyListeners();
  }

  // Helper methods
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _error = error;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
    notifyListeners();
  }

  void clearError() {
    _clearError();
  }
}
