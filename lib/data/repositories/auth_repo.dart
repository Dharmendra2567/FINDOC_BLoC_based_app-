import 'dart:async';

class AuthRepository {
  Future<bool> login(String email, String password) async {
    // Mock API delay
    await Future.delayed(Duration(seconds: 2));
    // Always return true for this assignment
    return true;
  }
}
