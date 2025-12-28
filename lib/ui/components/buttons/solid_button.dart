import 'package:flutter/material.dart';
import 'package:tutoke_app/util/constants/colors.dart';

class SolidButton extends StatefulWidget {
  final VoidCallback onPressed;
  final String text;
  final Color bgColor;
  final Color fgColor;
  final Color textColor;
  final EdgeInsets padding;
  final double borderRadius;
  final TextStyle textStyle;
  final bool autofocus;

  const SolidButton({
    super.key,
    required this.onPressed,
    this.text = 'Agree',
    this.bgColor = kPrimaryBlackColor,
    this.textColor = Colors.white,
    this.padding = const EdgeInsets.symmetric(vertical: 8, horizontal: 32),
    this.borderRadius = 100.0,
    this.textStyle = const TextStyle(fontSize: 16),
    this.fgColor = Colors.transparent,
    this.autofocus = false,
  });

  @override
  State<SolidButton> createState() => _SolidButtonState();
}

class _SolidButtonState extends State<SolidButton> {
  bool isLoading = false;

  void handlePress() async {
    setState(() {
      isLoading = true;
    });
    widget.onPressed();
    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isLoading ? null : handlePress,
      autofocus: widget.autofocus,
      style: ElevatedButton.styleFrom(
        elevation: 0.0,
        padding: widget.padding,
        shape: RoundedRectangleBorder(
            side: BorderSide(color: widget.fgColor, width: 1.5),
            borderRadius: BorderRadius.circular(widget.borderRadius)),
        backgroundColor: widget.bgColor,
        foregroundColor: widget.textColor,
      ),
      child: isLoading
          ? SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: widget.fgColor,
              ),
            )
          : Text(
              style: widget.textStyle,
              widget.text,
            ),
    );
  }
}
