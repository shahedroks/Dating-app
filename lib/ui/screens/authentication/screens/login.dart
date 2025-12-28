import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tutoke_app/controllers/auth_controller.dart';
import 'package:tutoke_app/controllers/profile_controller.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/ui/screens/authentication/screens/signup.dart';
import 'package:tutoke_app/ui/screens/discovery/screens/user_main.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/ui/components/buttons/solid_icon_button.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  late AuthController _authController;
  late ProfileController _profileController;

  @override
  void initState() {
    super.initState();
    _authController = AuthController();
    _profileController = ProfileController(
      Provider.of<UserProvider>(context, listen: false),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhiteColor,
      body: Stack(
        children: [
          // Background
          Positioned.fill(
            child: Image.asset(
              'assets/images/login_bg.png',
              fit: BoxFit.cover,
            ),
          ),

          // Content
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
                      text: 'Explore, Connect \nand Ignite ',
                      style: GoogleFonts.poppins(
                        color: kPrimaryBlackColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 30,
                        letterSpacing: -0.30,
                        height: 1.3,
                      ),
                      children: [
                        TextSpan(
                          text: 'Sparks',
                          style: GoogleFonts.poppins(
                            color: kPrimaryColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 30,
                            letterSpacing: -0.30,
                            height: 1.3,
                          ),
                        ),
                        TextSpan(
                          text: ' \nwith every swipe',
                          style: GoogleFonts.poppins(
                            color: kPrimaryBlackColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 30,
                            letterSpacing: -0.30,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Gap(42),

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
                    text: 'Login with Google',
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
                    text: 'Login with Apple ID',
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
                          color: Color(0xFF292727),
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
                                builder: (context) => const SignUp()),
                          );
                        },
                        child: const Text(
                          'Sign Up',
                          style: TextStyle(
                            color: Color(0xFF0A0A0A),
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
