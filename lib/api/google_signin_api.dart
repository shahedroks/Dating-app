import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/models/user_login_model.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

// Stub Google Sign In API - No actual Google sign-in for UI-only mode
class GoogleSignInApi {
  static Future<UserLoginModel?> login() async {
    debugPrintCustom('Stub: Google Sign In skipped (UI-only mode)');
    // Return dummy user info for UI-only mode
    await Future.delayed(const Duration(milliseconds: 500)); // Simulate network delay
    return UserLoginModel(
      email: 'demo@example.com',
      idToken: 'stub_token',
    );
  }

  static Future<void> logout(BuildContext context) async {
    debugPrintCustom('Stub: Google Sign Out skipped (UI-only mode)');
    if (!context.mounted) return;
    _clearUser(context);
  }

  static void _clearUser(BuildContext context) {
    Provider.of<UserProvider>(context, listen: false).clearUser();
    debugPrintCustom('User cleared from provider');
  }
}
