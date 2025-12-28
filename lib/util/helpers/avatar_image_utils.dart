import 'dart:io';

import 'package:flutter/material.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

class AvatarUtils {
  static Widget buildAvatarImage({
    required String imagePath,
    required double radius,
    Widget Function(BuildContext, Object, StackTrace?)? errorWidget,
    Widget? loadingIndicator,
  }) {
    if (imagePath.isEmpty) {
      debugPrintCustom('imagePath is empty');
      return buildGradientPlaceholder(width: radius * 2, height: radius * 2);
    }

    return imagePath.startsWith('http')
        ? buildNetworkImage(
            imagePath: imagePath,
            radius: radius,
            errorWidget: errorWidget,
            loadingIndicator: loadingIndicator,
          )
        : buildLocalImage(radius: radius);
  }

  static Widget buildNetworkImage(
      {required String imagePath,
      required double radius,
      Widget Function(BuildContext, Object, StackTrace?)? errorWidget,
      Widget? loadingIndicator}) {
    return Image.network(
      imagePath,
      fit: BoxFit.cover,
      errorBuilder: errorWidget ??
          (context, error, stackTrace) => buildPlaceholder(radius: radius),
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return loadingIndicator ?? buildLoadingIndicator();
      },
    );
  }

  static Widget buildLocalImage({required double radius}) {
    // Customize local image handling if needed, currently returning placeholder
    return buildPlaceholder(radius: radius);
  }

  static Widget buildPlaceholder({required double radius}) {
    return Icon(
      Icons.person,
      color: Colors.grey,
      size: radius * 1.5,
    );
  }

  static Widget buildGradientPlaceholder({
    required double width,
    required double height,
    double borderRadius = 35.0,
    List<Color>? colors,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        gradient: LinearGradient(
          colors: colors ?? [kPrimaryColor, Colors.blue],
          begin: Alignment.topLeft,
          end: Alignment.bottomCenter,
        ),
      ),
    );
  }

  static Widget buildLoadingIndicator() {
    return const Center(
      child: CircularProgressIndicator(
        strokeWidth: 2.0,
        valueColor: AlwaysStoppedAnimation<Color>(kSecondaryColor),
      ),
    );
  }

  static Widget buildOnlineIndicator({bool isOnline = false}) {
    return CircleAvatar(
      backgroundColor: kWhiteColor,
      radius: 8,
      child: CircleAvatar(
        backgroundColor: isOnline ? kDarkGreenColor : kLightGreyColor,
        radius: 6,
      ),
    );
  }

  List<File>? parseImages(List<dynamic>? assets) {
    if (assets == null) return null;
    return assets.map<File>((asset) => File(asset['url'])).toList();
  }
}
