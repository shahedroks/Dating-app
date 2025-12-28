import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tutoke_app/util/constants/colors.dart';

class OutlinedInput extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController textController;
  final Function(String?)? onFieldSubmitted;
  final String? Function(String?)? validator;
  final VoidCallback? onTap;
  final TextInputType? keyboardType;
  final int minLines;
  final int maxLines;
  final int maxLength;
  final MaxLengthEnforcement maxLengthEnforcement;
  final String hintText;
  final String labelText;
  final Widget? suffixIcon;
  final bool readOnly;
  final bool autofocus;

  const OutlinedInput({
    super.key,
    required this.formKey,
    required this.textController,
    required this.labelText,
    this.onFieldSubmitted,
    this.onTap,
    this.validator,
    this.keyboardType = TextInputType.phone,
    this.minLines = 1,
    this.maxLines = 1,
    this.maxLength = 13,
    this.maxLengthEnforcement = MaxLengthEnforcement.none,
    this.hintText = '+255',
    this.suffixIcon,
    this.readOnly = false,
    this.autofocus = false,
  });

  @override
  State<OutlinedInput> createState() => _OutlinedInputState();
}

class _OutlinedInputState extends State<OutlinedInput> {
  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: TextFormField(
        autofocus: widget.autofocus,
        controller: widget.textController,
        onFieldSubmitted: widget.onFieldSubmitted,
        onTap: widget.onTap,
        validator: widget.validator,
        cursorColor: kLightBlackColor,
        minLines: widget.minLines,
        maxLines: widget.maxLines,
        maxLength: widget.maxLength,
        maxLengthEnforcement: widget.maxLengthEnforcement,
        keyboardType: widget.keyboardType,
        decoration: InputDecoration(
          counterText: '',
          hintText: widget.hintText,
          hintStyle: const TextStyle(
            color: kThinGreyColor,
            fontSize: 16,
            fontFamily: 'Inter',
            fontWeight: FontWeight.w600,
          ),
          labelText: widget.labelText,
          labelStyle: const TextStyle(
            color: kLightBlackColor,
            fontSize: 16,
            fontFamily: 'Inter',
            fontWeight: FontWeight.w500,
          ),
          border: const OutlineInputBorder(
            borderSide: BorderSide(color: kLightGreyColor),
            borderRadius: BorderRadius.all(Radius.circular(14)),
          ),
          enabledBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: kLightGreyColor),
            borderRadius: BorderRadius.all(Radius.circular(14)),
          ),
          focusedBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(14)),
          ),
          suffixIcon: widget.suffixIcon,
        ),
        readOnly: widget.readOnly,
      ),
    );
  }
}
