import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tutoke_app/ui/screens/onboarding/enable_location.dart';
import 'package:tutoke_app/ui/widgets/papers/back_box_with_actions.dart';
import 'package:tutoke_app/ui/components/buttons/solid_button.dart';
import 'package:tutoke_app/util/constants/colors.dart';

class Compliance extends StatelessWidget {
  const Compliance({super.key});

  @override
  Widget build(BuildContext context) {
    return BackBoxWithActions(
      body: SafeArea(
        child: Scaffold(
          backgroundColor: kWhiteColor,
          body: Padding(
            padding: const EdgeInsets.only(bottom: 32.0),
            child: Column(children: [
              Expanded(
                child: Column(children: [
                  const Image(
                    height: 250,
                    image: AssetImage('assets/images/terms.png'),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Welcome to FlingTopia',
                            style: TextStyle(
                              color: kPrimaryBlackColor,
                              fontSize: 20,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Please follow the house rules',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              termsList('Play it Cool',
                                  'Respect others and treat them as you would like to be treated'),
                              const SizedBox(height: 20),
                              termsList('Be Safe',
                                  'Don\'t be too quick to give out personal information. Date Safely.'),
                              const SizedBox(height: 20),
                              termsList('Be Proactive',
                                  'Respect others and treat them as you would like to be treated'),
                              const SizedBox(height: 20),
                              const Text(
                                'By clicking you agree to the T&Cs.',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w200,
                                ),
                              ),
                              const SizedBox(height: 16),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ]),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SolidButton(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 18),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const EnableLocation()),
                        );
                      },
                      text: 'Agree',
                    ),
                  ],
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }

  Column termsList(String title, String description) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SvgPicture.asset(
              'assets/svgs/tick.svg',
              semanticsLabel: 'Secure/Verified SVG',
              height: 16,
            ),
            const SizedBox(width: 12),
            Text(
              title,
              style: const TextStyle(
                  fontSize: 15,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          description,
          style: const TextStyle(
              fontSize: 15, fontFamily: 'Poppins', fontWeight: FontWeight.w400),
        )
      ],
    );
  }
}
