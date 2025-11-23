import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthProvider extends ChangeNotifier {
  final supabase = Supabase.instance.client;
  bool isLoading = false;
  String? error;

  Future<bool> signUp(String email, String password) async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      final res = await supabase.auth.signUp(
        email: email,
        password: password,
      );

      return res.user != null;
    } on AuthException catch (e) {
      error = e.message;
      return false;
    } catch (e) {
      error = 'Unknown error';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> login(String email, String password) async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      final res = await supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      return res.user != null;
    } on AuthException catch (e) {
      error = e.message;
      return false;
    } catch (e) {
      error = 'Unknown error';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await supabase.auth.signOut();
  }
}
