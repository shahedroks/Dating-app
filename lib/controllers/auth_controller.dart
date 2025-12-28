import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/api/google_signin_api.dart';
import 'package:tutoke_app/enums/sign_up_method_enum.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/services/api_service.dart';
import 'package:tutoke_app/ui/screens/authentication/screens/login.dart';
import 'package:tutoke_app/ui/screens/onboarding/phone_number.dart';
import 'package:tutoke_app/ui/screens/discovery/screens/user_main.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';
import 'package:tutoke_app/util/helpers/network_util.dart';

class AuthController {
  Future<void> handleGoogleSignIn(BuildContext context) async {
    bool isConnected = await NetworkUtil.checkInternetConnectivity();
    if (!context.mounted) return;
    final accessToken =
        Provider.of<UserProvider>(context, listen: false).accessToken;
    // bool isUserLoggedIn = await TokenService.verifyToken(context);

    if (!isConnected) {
      Fluttertoast.showToast(
        msg:
            'No internet connection. Please check your connection and try again!',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.blue.shade400,
        textColor: Colors.black,
        fontSize: 16.0,
      );
      return;
    }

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
        // Send user data to the server to check if user is registered
        final successLogin = await ApiService.sendLoginData(context);

        debugPrintCustom('Send Login Data API response is: $successLogin');
        if (!context.mounted) return;
        // If success send them to user home page
        // Else send them to phone number page
        if (!successLogin) {
          final successAuth = await ApiService.sendAuthData(context);
          if (!context.mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                  'Welcome! It looks like you are new here. Let us get you registered!'),
            ),
          );

          if (successAuth) {
            // TODO: should push replacement
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const PhoneNumber(),
              ),
            );
          }
          return;
        }
        debugPrintCustom('Successful login so redirecting: $successLogin');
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
    bool isConnected = await NetworkUtil.checkInternetConnectivity();
    if (!context.mounted) return;
    if (isConnected) {
      debugPrintCustom('Logging out now....');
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
    } else {
      Fluttertoast.showToast(
        msg:
            'No internet connection. Please check your connection and try again!',
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.black,
        textColor: Colors.white,
        fontSize: 16.0,
      );
    }
  }
}
