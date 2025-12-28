import 'package:flutter/material.dart';

class CustomCheckbox extends StatelessWidget {
  final bool isSelected;
  final VoidCallback onSelected;
  final Color? checkColor;
  final Color? checkSelectedBgColor;

  const CustomCheckbox({
    super.key,
    required this.isSelected,
    required this.onSelected,
    this.checkColor,
    this.checkSelectedBgColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onSelected,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSelected ? checkSelectedBgColor : null,
          boxShadow: [
            BoxShadow(
              color: isSelected ? Colors.white : Colors.black.withOpacity(0.4),
            ),
            BoxShadow(
              color: Colors.white,
              offset: isSelected ? const Offset(0, 0) : const Offset(0, 2),
              spreadRadius: -1,
            ),
          ],
        ),
        child: isSelected
            ? Icon(
                Icons.check,
                size: 20,
                color: checkColor ?? Colors.black,
              )
            : null,
      ),
    );
  }
}
