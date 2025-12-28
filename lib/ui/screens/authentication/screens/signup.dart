import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tutoke_app/ui/components/buttons/solid_icon_button.dart';
import 'package:tutoke_app/ui/screens/authentication/screens/login.dart';
import 'package:tutoke_app/ui/screens/discovery/screens/user_main.dart';
import 'package:tutoke_app/util/constants/colors.dart';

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

                  // Buttons - Direct navigation to UserMain (UI-only mode)
                  SolidIconButton(
                    onPressed: () {
                      // Skip authentication, directly navigate to main screen
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const UserMain()),
                      );
                    },
                    text: 'Sign Up with Google',
                    imagePath: 'assets/icons/google_logo.png',
                  ),
                  const Gap(12),
                  SolidIconButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const UserMain()),
                      );
                    },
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

