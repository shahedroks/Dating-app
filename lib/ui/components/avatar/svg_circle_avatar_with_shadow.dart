import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SvgCircleAvatarWithShadow extends StatelessWidget {
  final double radius;
  final Color backgroundColor;
  final Color boxShadowColor;
  final String svgAsset;
  final BoxFit fit;
  final double blurRadius;
  final Offset offset;
  final VoidCallback? onTap;

  const SvgCircleAvatarWithShadow({
    super.key,
    required this.radius,
    required this.backgroundColor,
    this.boxShadowColor = const Color(0x1A000000),
    required this.svgAsset,
    this.fit = BoxFit.contain,
    this.blurRadius = 4.0,
    this.offset = const Offset(0, 3),
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: boxShadowColor, // Color with 10% opacity
              offset: offset, // horizontal and vertical offset
              blurRadius: blurRadius, // blur radius
            ),
          ],
        ),
        child: CircleAvatar(
          radius: radius,
          backgroundColor: backgroundColor,
          child: ClipOval(
            child: SvgPicture.asset(
              svgAsset,
              fit: fit,
            ),
          ),
        ),
      ),
    );
  }
}
