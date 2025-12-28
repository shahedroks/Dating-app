import 'package:flutter/material.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:tutoke_app/util/helpers/avatar_image_utils.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

class UserAvatar extends StatelessWidget {
  final String imagePath;
  final double radius;
  final Color? backgroundColor;
  final Alignment alignment;
  final Widget? overlayWidget;

  const UserAvatar({
    super.key,
    required this.imagePath,
    this.radius = 24.0,
    this.backgroundColor,
    this.alignment = Alignment.topCenter,
    this.overlayWidget,
  });

  @override
  Widget build(BuildContext context) {
    debugPrintCustom('Image path: $imagePath');
    return Stack(
      children: [
        ClipOval(
          clipper: CircleClipper(radius: radius),
          child: Container(
            width: radius * 2, // Avatar diameter
            height: radius * 2, // Avatar diameter
            color: backgroundColor ?? kLightGreyColor,
            child: AvatarUtils.buildAvatarImage(
              imagePath: imagePath,
              radius: radius,
            ),
          ),
        ),
        if (overlayWidget != null)
          Positioned(
            top: 0,
            right: 0,
            child: overlayWidget!,
          ),
      ],
    );
  }
}

class CircleClipper extends CustomClipper<Rect> {
  final double radius;

  CircleClipper({required this.radius});

  @override
  Rect getClip(Size size) {
    return Rect.fromLTWH(0, 0, radius * 2, radius * 2);
  }

  @override
  bool shouldReclip(CircleClipper oldClipper) {
    return oldClipper.radius != radius;
  }
}
