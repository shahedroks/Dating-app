import 'package:flutter/material.dart';
import 'package:tutoke_app/util/constants/colors.dart';

class CircleAvatarWithBorder extends StatelessWidget {
  final double radius;
  final Widget widget;
  final Color borderColor;
  final Color? backgroundColor;
  final double borderWidth;
  final VoidCallback? onTap;

  const CircleAvatarWithBorder({
    super.key,
    required this.radius,
    required this.widget,
    required this.borderColor,
    this.backgroundColor,
    required this.borderWidth,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      splashColor: kPrimaryColor,
      child: Container(
        width: radius * 2 + borderWidth * 2,
        height: radius * 2 + borderWidth * 2,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: borderColor,
            width: borderWidth,
          ),
        ),
        child: CircleAvatar(
          backgroundColor: backgroundColor,
          radius: radius,
          child: ClipOval(
            clipBehavior: Clip.none,
            child: Center(child: widget),
          ),
        ),
      ),
    );
  }
}
