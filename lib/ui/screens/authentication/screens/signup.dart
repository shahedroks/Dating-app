import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tutoke_app/api/google_signin_api.dart';
import 'package:tutoke_app/enums/sign_up_method_enum.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/ui/components/buttons/solid_icon_button.dart';
import 'package:tutoke_app/ui/screens/authentication/screens/login.dart';
import 'package:tutoke_app/ui/screens/onboarding/phone_number.dart';
import 'package:tutoke_app/ui/screens/discovery/screens/user_main.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/services/api_service.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';
import 'package:tutoke_app/util/helpers/network_util.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhiteColor,
      body: Stack(
        children: [
          // Background
          Positioned.fill(
            child: Image.asset(
              'assets/images/signup_bg.png',
              fit: BoxFit.cover,
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(flex: 2),

                  // Title
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                        text: 'Discover \nChat & Find \nyour ',
                        style: GoogleFonts.poppins(
                          color: kPrimaryBlackColor,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          letterSpacing: -0.30,
                          height: 1.3,
                        ),
                        children: [
                          TextSpan(
                            text: 'Spark',
                            style: GoogleFonts.poppins(
                              color: kPrimaryColor,
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              letterSpacing: -0.30,
                              height: 1.3,
                            ),
                          )
                        ]),
                  ),

                  const Gap(24),

                  // Subtitle
                  const Text(
                    'We designed a platform \nfor you to find a partner',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: kPrimaryBlackColor,
                      fontSize: 16,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w400,
                      height: 1.3,
                    ),
                  ),

                  const Gap(26),

                  // Buttons
                  SolidIconButton(
                    onPressed: () => _googleSignUp(context),
                    text: 'Sign Up with Google',
                    imagePath: 'assets/icons/google_logo.png',
                  ),
                  const Gap(12),
                  SolidIconButton(
                    onPressed: () => _appleSignUp(context),
                    text: 'Sign Up with Apple ID',
                    imagePath: 'assets/icons/apple_logo.png',
                  ),

                  const Gap(15),

                  // Forgot password
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      const Text(
                        'Already have an account? ',
                        style: TextStyle(
                          color: kSemiBlackColor,
                          fontSize: 14,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          height: 0.09,
                        ),
                      ),
                      TextButton(
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const Login()),
                          );
                        },
                        child: const Text(
                          'Log in',
                          style: TextStyle(
                            color: kPrimaryBlackColor,
                            fontSize: 14,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w600,
                            decoration: TextDecoration.underline,
                            height: 0.09,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Spacer(flex: 1),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Future _googleSignUp(BuildContext context) async {
  debugPrintCustom('Signing up with Google...');
  bool isConnected = await NetworkUtil.checkInternetConnectivity();

  if (!context.mounted) return;

  if (!isConnected) {
    _showSnackBar(context,
        'No internet connection. Please check your connection and try again!');
    return;
  }

  try {
    final userInfo = await GoogleSignInApi.login();

    if (!context.mounted) return;

    if (userInfo == null) {
      debugPrintCustom('Signup Failed. No user info');
      return;
    } else {
      debugPrintCustom('User email: ${userInfo.email}');
      debugPrintCustom('User idToken: ${userInfo.idToken}');

      // Set the user info in the UserProvider
      Provider.of<UserProvider>(context, listen: false).setUser(
        email: userInfo.email,
        idToken: userInfo.idToken,
        service: SignUpMethod.GOOGLE,
      );
      // TODO: CONTINUE INTEGRATION FLOW WITH HANDLER
      // TODO: HANDLE VARIOUS SITUATION INCLUDING MISSING PROFILE ETC
      final successRegister = await ApiService.sendAuthData(context);
      if (!context.mounted) return;

      // If not successRegister that means that the user already exists hence,
      // then also apply sendLoginData() and send them to user home page
      // Else send them to phone number page
      if (!successRegister) {
        final successLogin = await ApiService.sendLoginData(context);
        if (!context.mounted) return;

        if (successLogin) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const UserMain(),
            ),
          );
        }
        return;
      }

      debugPrintCustom('Successful register so redirecting: $successRegister');
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const PhoneNumber(),
        ),
      );
    }
  } catch (error) {
    debugPrintCustom('Error during Google sign-up: $error');
  }
}

Future _appleSignUp(BuildContext context) async {
  debugPrintCustom('Signing up with Apple');

  try {
    // do something
    // Set the user info in the UserProvider
    // Provider.of<UserProvider>(context, listen: false)
    //     .setUser(userInfo.email, userInfo.idToken, SignUpMethod.APPLE);
  } catch (error) {
    // do something else
  }
}

void _showSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message)),
  );
}
