import 'package:flutter/material.dart';
import 'package:tutoke_app/util/constants/colors.dart';

class MyOutlinedButton extends StatefulWidget {
  final Future<void> Function() onPressed;
  final String text;
  final Color bgColor;
  final Color fgColor;
  final Color textColor;
  final Color borderColor;
  final double borderRadius;
  final EdgeInsets padding;
  final TextStyle textStyle;

  const MyOutlinedButton({
    super.key,
    required this.onPressed,
    this.text = 'Agree',
    this.bgColor = Colors.transparent,
    this.borderColor = kPrimaryBlackColor,
    this.textColor = kPrimaryBlackColor,
    this.fgColor = kPrimaryBlackColor,
    this.borderRadius = 100.0,
    this.padding = const EdgeInsets.symmetric(vertical: 8, horizontal: 32),
    this.textStyle = const TextStyle(fontSize: 16),
  });

  @override
  State<MyOutlinedButton> createState() => _MyOutlinedButtonState();
}

class _MyOutlinedButtonState extends State<MyOutlinedButton> {
  bool isLoading = false;

  void handlePress() async {
    setState(() {
      isLoading = true;
    });
    await widget.onPressed();
    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: isLoading ? null : handlePress, // Disable when loading
      style: OutlinedButton.styleFrom(
        surfaceTintColor: Colors.transparent,
        padding: widget.padding,
        backgroundColor: widget.bgColor,
        foregroundColor: widget.textColor,
        side: BorderSide(color: widget.borderColor),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
        ),
      ),
      child: isLoading // use the local isLaoding state
          ? SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: widget.fgColor, // Use fgColor for consistency
              ),
            )
          : Text(
              widget.text,
              style: widget.textStyle,
            ),
    );
  }
}
