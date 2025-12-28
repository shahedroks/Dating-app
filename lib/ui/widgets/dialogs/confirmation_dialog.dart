import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:tutoke_app/ui/components/buttons/outline_button.dart';
import 'package:tutoke_app/ui/components/buttons/solid_button.dart';
import 'package:tutoke_app/util/constants/colors.dart';

class ConfirmationDialog extends StatelessWidget {
  final String title;
  final String content;
  final String confirmText;
  final String cancelText;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;

  const ConfirmationDialog({
    super.key,
    this.title = "Confirmation",
    this.content = "Are you sure?",
    this.confirmText = "Accept",
    this.cancelText = "Cancel",
    this.onConfirm,
    this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: kWhiteColor,
      surfaceTintColor: Colors.transparent,
      title: Text(title),
      titleTextStyle: const TextStyle(
        color: kPrimaryBlackColor,
        fontSize: 24.0,
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w600,
      ),
      content: Text(
        content,
        textAlign: TextAlign.center,
      ),
      contentTextStyle: const TextStyle(
        color: kPrimaryBlackColor,
        fontSize: 16.0,
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w400,
      ),
      actions: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SolidButton(
              textColor: kWhiteColor,
              onPressed: () async {
                if (onConfirm != null) {
                  onConfirm!();
                }
              },
              text: confirmText,
            ),
            const Gap(6.0),
            MyOutlinedButton(
              onPressed: () async {
                if (onCancel != null) {
                  onCancel!(); // Call the onCancel callback if provided
                } else {
                  Navigator.pop(
                      context); // Close the dialog if no onCancel callback is provided
                }
              },
              text: cancelText,
              textColor: kPrimaryBlackColor,
              borderColor: kLightGreyColor,
            ),
          ],
        )
      ],
      actionsAlignment: MainAxisAlignment.center,
    );
  }
}
