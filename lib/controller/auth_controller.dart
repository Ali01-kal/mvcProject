import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:mvc_project_datagroup/model/app_user.dart';
import '../services/auth_service.dart';

class AuthController extends ChangeNotifier {
  final AuthService _service;

  AuthController(this._service);

  AppUser? user;
  bool isLoading = false;
  String? error;

  StreamSubscription? _sub;

  void startAuthListener() {
    _sub?.cancel();
    _sub = _service.authStateChanges().listen((firebaseUser) {
      user = firebaseUser == null ? null : AppUser.fromFirebase(firebaseUser);
      notifyListeners();
    });
  }

  Future<void> login(String email, String password) async {
    _setLoading(true);
    try {
      error = null;
      await _service.signIn(email: email.trim(), password: password);
    } catch (e) {
      error = _prettyError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> register(String email, String password) async {
    _setLoading(true);
    try {
      error = null;
      await _service.signUp(email: email.trim(), password: password);
    } catch (e) {
      error = _prettyError(e);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> logout() async {
    _setLoading(true);
    try {
      error = null;
      await _service.signOut();
    } catch (e) {
      error = _prettyError(e);
    } finally {
      _setLoading(false);
    }
  }

  void clearError() {
    error = null;
    notifyListeners();
  }

  void _setLoading(bool v) {
    isLoading = v;
    notifyListeners();
  }

  String _prettyError(Object e) {
    final msg = e.toString();
    return msg.replaceAll('FirebaseAuthException: ', '');
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}