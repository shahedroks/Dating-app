import 'package:flutter/material.dart';
import 'package:tutoke_app/util/helpers/avatar_image_utils.dart';
import 'user_avatar.dart';

class UserAvatarOnlineIndicator extends StatelessWidget {
  final String imagePath;
  final bool isOnline;
  final double radius;

  const UserAvatarOnlineIndicator({
    super.key,
    required this.imagePath,
    required this.isOnline,
    this.radius = 32.0,
  });

  @override
  Widget build(BuildContext context) {
    return UserAvatar(
      imagePath: imagePath,
      radius: radius,
      overlayWidget: AvatarUtils.buildOnlineIndicator(isOnline: isOnline),
    );
  }
}
