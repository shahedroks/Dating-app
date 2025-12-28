import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:tutoke_app/ui/screens/authentication/screens/signup.dart';
import 'package:flutter/material.dart';
import 'package:tutoke_app/util/constants/colors.dart';

class Start extends StatefulWidget {
  const Start({super.key});

  @override
  State<Start> createState() => _StartState();
}

class _StartState extends State<Start> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(bottom: 24.0),
        child: Column(children: [
          const Expanded(
            child: SizedBox(
              width: double.infinity,
              child: Image(
                image: AssetImage(
                  "assets/images/welcome_noodles.png",
                ),
                fit: BoxFit.fill,
              ),
            ),
          ),
          Transform.translate(
            offset: const Offset(0, -40),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text.rich(
                    TextSpan(
                      text: 'Spice Up \nYour Love ',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 48,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w900,
                        height: 1,
                      ),
                      children: [
                        TextSpan(
                          text: 'Life',
                          style: TextStyle(
                            color: kPrimaryColor,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.start,
                  ),

                  const Gap(16),
                  const Text(
                    style: TextStyle(
                      fontSize: 16,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w400,
                      height: 1.1,
                    ),
                    "Unveil your Quirks, passions, and adventures. Let's match, chat, and explore the vibrant tapestry of personalities waiting to meet you!",
                  ),
                  const Gap(32),

                  // ==== Get started Button =====
                  Align(
                    alignment: Alignment.centerRight,
                    child: Directionality(
                      textDirection: TextDirection.rtl,
                      child: ElevatedButton.icon(
                        onPressed: // Navigate to the next page
                            () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const SignUp()),
                          );
                        },
                        autofocus: true,
                        label: const Text(
                          "Get Started",
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                        icon: SvgPicture.asset(
                          'assets/svgs/welcome-star.svg',
                          semanticsLabel: 'Get Started Star Icon',
                          height: 16.0,
                        ),
                        style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16)),
                            backgroundColor: kDarkBlackColor,
                            padding: const EdgeInsets.symmetric(
                                vertical: 18, horizontal: 19),
                            textStyle: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Sora',
                            )),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ]),
      ),
    );
  }
}
