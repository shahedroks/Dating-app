import 'package:flutter/material.dart';
import 'package:tutoke_app/util/constants/colors.dart';

class SolidIconButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final String imagePath;
  final Color borderColor;

  const SolidIconButton({
    super.key,
    required this.onPressed,
    required this.text,
    required this.imagePath,
    this.borderColor = kThinGreyColor,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      label: Text(
        text,
        style: const TextStyle(
          fontFamily: 'Inter',
          fontWeight: FontWeight.w600,
        ),
      ),
      icon: Padding(
        padding: const EdgeInsets.only(right: 8.0),
        child: Image(
          height: 20,
          width: 20,
          image: AssetImage(imagePath),
        ),
      ),
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 46, vertical: 17),
        textStyle: const TextStyle(
          fontSize: 16,
          color: kWhiteColor,
        ),
        side: const BorderSide(style: BorderStyle.none),
      ),
    );
  }
}
