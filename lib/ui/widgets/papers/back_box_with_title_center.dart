import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tutoke_app/util/constants/colors.dart';

class BackBoxWithTitle extends StatelessWidget {
  final Widget body;
  final Color backButtonColor;
  final double elevation;
  final double leadingWidth;
  final double titleSpacing;
  final double scrolledUnderElevation;
  final Color appBarBgColor;
  final Color bgColor;
  final dynamic title;
  final bool centerTitle;
  final EdgeInsets padding;
  final VoidCallback? onBackButtonPressed;
  final List<Widget>? actions;

  const BackBoxWithTitle({
    super.key,
    required this.body,
    this.backButtonColor = kPrimaryBlackColor,
    this.elevation = 0.0,
    this.leadingWidth = 48.0,
    this.titleSpacing = 0.0,
    this.scrolledUnderElevation = 0.0,
    this.appBarBgColor = Colors.white,
    this.bgColor = Colors.white,
    this.onBackButtonPressed,
    required this.title,
    this.centerTitle = false,
    this.padding = const EdgeInsets.only(bottom: 20, left: 0, right: 0),
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: scrolledUnderElevation,
        centerTitle: centerTitle,
        elevation: elevation,
        backgroundColor: appBarBgColor,
        leadingWidth: leadingWidth,
        leading: Padding(
          padding: const EdgeInsets.only(left: 0.0, right: 0.0),
          child: IconButton(
            icon: SvgPicture.asset(
              'assets/svgs/arrow-left.svg',
              semanticsLabel: 'Back Button AppBar',
              height: 14.0,
            ),
            color: backButtonColor,
            onPressed:
                onBackButtonPressed ?? () => Navigator.pop(context, true),
          ),
        ),
        title: title is String
            ? Text(
                title,
                style: const TextStyle(
                  color: kPrimaryBlackColor,
                  fontSize: 18.0,
                  fontFamily: 'inter',
                  fontWeight: FontWeight.bold,
                ),
              )
            : title as Widget, // Cast to [Widget] if it's not a String
        titleSpacing: titleSpacing,
        actions: actions ?? [],
      ),
      backgroundColor: bgColor,
      body: SafeArea(
        child: Padding(
          padding: padding,
          child: body,
        ),
      ),
    );
  }
}
