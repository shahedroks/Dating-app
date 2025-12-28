import 'package:flutter/material.dart';
import 'package:tutoke_app/ui/widgets/papers/back_box_with_actions.dart';
import 'package:tutoke_app/ui/components/buttons/solid_button.dart';
import 'package:tutoke_app/util/constants/colors.dart';

class OnboardingPaper extends StatefulWidget {
  final VoidCallback onContinuePressed;
  final String title;
  final String description;
  final String continueButtonText;
  final Widget body;

  const OnboardingPaper({
    super.key,
    required this.body,
    required this.title,
    required this.description,
    required this.onContinuePressed,
    this.continueButtonText = 'Continue',
  });

  @override
  State<OnboardingPaper> createState() => _OnboardingPaperState();
}

class _OnboardingPaperState extends State<OnboardingPaper> {
  @override
  Widget build(BuildContext context) {
    return BackBoxWithActions(
      body: Padding(
        padding: const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ======= Title ========
                    Text(
                      widget.title,
                      style: const TextStyle(
                        color: kPrimaryBlackColor,
                        fontSize: 25,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8.0),

                    // ======= Description ========
                    Text(
                      widget.description,
                      style: const TextStyle(
                        color: kLightBlackColor,
                        fontSize: 16,
                        fontFamily: 'Inter',
                      ),
                    ),
                    const SizedBox(height: 24.0),

                    // ======= Body ========
                    widget.body,
                  ],
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SolidButton(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 18),
                  onPressed: widget.onContinuePressed,
                  text: widget.continueButtonText,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
