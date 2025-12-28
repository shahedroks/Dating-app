import 'package:flutter/material.dart';
import 'package:tutoke_app/controllers/auth_controller.dart';
import 'package:tutoke_app/ui/components/buttons/outline_button.dart';
import 'package:tutoke_app/ui/components/buttons/solid_button.dart';
import 'package:tutoke_app/util/constants/colors.dart';

class SignOutDialog extends StatelessWidget {
  const SignOutDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController authController = AuthController();

    // TODO: Implement the use of the  [ConfirmationDialog] widget
    return AlertDialog(
      backgroundColor: kWhiteColor,
      surfaceTintColor: kWhiteColor,
      title: const Text('Comeback Soon!?'),
      titleTextStyle: const TextStyle(
        color: kDarkBlackColor,
        fontSize: 24.0,
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w600,
      ),
      content: const Text(
        'Are you sure that you want to logout of this app?',
      ),
      contentTextStyle: const TextStyle(
        color: kPrimaryBlackColor,
        fontSize: 16.0,
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w400,
      ),
      actions: <Widget>[
        SolidButton(
          textColor: kWhiteColor,
          onPressed: () async {
            await authController.handleGoogleSignOut(context);
          },
          text: 'Yes',
        ),
        const SizedBox(width: 6.0),
        MyOutlinedButton(
          onPressed: () async {
            Navigator.pop(context); // Close the dialog
          },
          text: 'No',
          textColor: kPrimaryBlackColor,
          borderColor: kLightGreyColor,
        ),
      ],
    );
  }
}
