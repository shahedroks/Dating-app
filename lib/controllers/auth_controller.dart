import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/api/google_signin_api.dart';
import 'package:tutoke_app/enums/sign_up_method_enum.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/ui/screens/authentication/screens/login.dart';
import 'package:tutoke_app/ui/screens/discovery/screens/user_main.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

class AuthController {
  Future<void> handleGoogleSignIn(BuildContext context) async {
    // Stub: Skip network check for UI-only mode
    if (!context.mounted) return;
    final accessToken =
        Provider.of<UserProvider>(context, listen: false).accessToken;

    // check if the user already has an access token
    if (accessToken != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const UserMain(),
        ),
      );
    }

    try {
      final userInfo = await GoogleSignInApi.login();
      if (!context.mounted) return;
      if (userInfo != null) {
        debugPrintCustom('Google Sign in API response: $userInfo.toString()');
        Provider.of<UserProvider>(context, listen: false).setUser(
          email: userInfo.email,
          idToken: userInfo.idToken,
          service: SignUpMethod.GOOGLE,
        );
        // Stub: Skip API calls for UI-only mode
        debugPrintCustom('Stub: Auth API calls skipped (UI-only mode)');
        if (!context.mounted) return;
        // Always redirect to UserMain for UI-only mode
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const UserMain()),
        );
      } else {
        // This is the case where the user has not selected any account
        // while the Google Login API has presented a popup for them to select
        // their account and so they are returned to the login screen until
        // selected...
        return;
      }
    } catch (error) {
      Fluttertoast.showToast(
        msg: 'Google Sign in Failed: $error',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0,
      );
    }
  }

  Future<void> handleGoogleSignOut(BuildContext context) async {
    // Stub: Skip network check for UI-only mode
    if (!context.mounted) return;
    debugPrintCustom('Stub: Logging out (UI-only mode)');
    await GoogleSignInApi.logout(context);
    if (!context.mounted) return;
    Provider.of<UserProvider>(context, listen: false).clearUser();
    Fluttertoast.showToast(
      msg: 'Successfully logged out!',
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.black,
      fontSize: 16,
    );
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const Login(),
      ),
    );
  }
}
