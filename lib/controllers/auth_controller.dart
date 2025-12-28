import 'package:flutter/material.dart';
import 'package:tutoke_app/ui/screens/authentication/screens/login.dart';
import 'package:tutoke_app/ui/screens/discovery/screens/user_main.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

// Stub Auth Controller - No actual authentication for UI-only mode
class AuthController {
  Future<void> handleGoogleSignIn(BuildContext context) async {
    // Stub: Skip authentication for UI-only mode
    debugPrintCustom('Stub: Google Sign In skipped (UI-only mode)');
    if (!context.mounted) return;
    // Directly navigate to main screen
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const UserMain(),
      ),
    );
  }

  Future<void> handleGoogleSignOut(BuildContext context) async {
    // Stub: Skip network check for UI-only mode
    debugPrintCustom('Stub: Logging out (UI-only mode)');
    if (!context.mounted) return;
    // Directly navigate to login screen
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const Login(),
      ),
    );
  }
}
