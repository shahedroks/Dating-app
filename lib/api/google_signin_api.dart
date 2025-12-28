import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/models/user_login_model.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

class GoogleSignInApi {
  static final _googleSignIn = GoogleSignIn();

  static Future<UserLoginModel?> login() async {
    // check signed in status, then,
    // handle already signed in user, or fetch authentication tokens
    // return user info, debug log error
    try {
      GoogleSignInAccount? googleSignInAccount =
          await _getGoogleSignInAccount();
      if (googleSignInAccount != null) {
        final googleKey = await googleSignInAccount.authentication;
        debugPrintCustom('googleKey.idToken: ${googleKey.idToken}');
        debugPrintCustom('User email: ${googleSignInAccount.email}');
        final email = googleSignInAccount.email;
        final idToken = googleKey.idToken;
        if (idToken == null) {
          throw 'Error: idToken is null';
        }
        return UserLoginModel(
            email: email, idToken: idToken); // Ensure idToken is not null
      }
    } catch (error) {
      throw 'Error occurred during Google sign-in: $error';
    }
    return null;
  }

  static Future<void> logout(BuildContext context) async {
    // check if user is signed in first...
    // If not signed in, clear the user info
    // Else, if signed in, disconnect from Google and clear user info
    try {
      bool isSignedIn = await _googleSignIn.isSignedIn();
      if (!isSignedIn) {
        debugPrintCustom('Not signed in to Google during logout');
        if (!context.mounted) return;
        _clearUser(context);
        return;
      }

      await _googleSignIn.disconnect();
      if (!context.mounted) return;
      _clearUser(context);
    } catch (error) {
      throw 'Error occurred during Google sign-out: $error';
    }
  }

  static Future<GoogleSignInAccount?> _getGoogleSignInAccount() async {
    bool isSignedIn = await _googleSignIn.isSignedIn();

    debugPrintCustom('isSignedIn: $isSignedIn');

    return isSignedIn && _googleSignIn.currentUser != null
        ? _googleSignIn.currentUser
        : await _googleSignIn.signIn();
  }

  static void _clearUser(BuildContext context) {
    Provider.of<UserProvider>(context, listen: false).clearUser();
    debugPrintCustom('User cleared from provider');
  }
}
