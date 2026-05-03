import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

enum AuthStatus { uninitialized, authenticated, unauthenticated, profileIncomplete }

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  
  AuthStatus _status = AuthStatus.uninitialized;
  UserModel? _userModel;

  AuthStatus get status => _status;
  UserModel? get userModel => _userModel;

  AuthProvider() {
    _authService.authStateChanges.listen((data) {
      _checkCurrentUser(data.session?.user);
    });
  }

  Future<void> _checkCurrentUser(User? supabaseUser) async {
    if (supabaseUser == null) {
      _status = AuthStatus.unauthenticated;
      _userModel = null;
      notifyListeners();
    } else {
      _userModel = await _authService.getUserProfile(supabaseUser.id);
      if (_userModel == null || _userModel!.username == null) {
        _status = AuthStatus.profileIncomplete;
      } else {
        _status = AuthStatus.authenticated;
      }
      notifyListeners();
    }
  }

  Future<void> signUp(String email, String password) async {
    await _authService.signUp(email: email, password: password);
  }

  Future<void> signIn(String email, String password) async {
    await _authService.signIn(email: email, password: password);
  }

  Future<void> signOut() async {
    await _authService.signOut();
  }

  Future<bool> setupProfile(String username, String avatarUrl) async {
    final isUnique = await _authService.isUsernameUnique(username);
    if (!isUnique) return false;

    final supabaseUser = _authService.currentUser;
    if (supabaseUser != null) {
      final newUser = UserModel(
        id: supabaseUser.id,
        email: supabaseUser.email!,
        username: username,
        avatarUrl: avatarUrl,
        createdAt: DateTime.now(),
      );
      await _authService.createUserProfile(newUser);
      await _checkCurrentUser(supabaseUser);
      return true;
    }
    return false;
  }
}
