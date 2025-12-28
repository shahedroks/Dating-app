import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tutoke_app/util/constants/colors.dart';

class BackBoxWithActions extends StatelessWidget {
  final Widget body;
  final Color backButtonColor;
  final double elevation;
  final double leadingWidth;
  final double scrolledUnderElevation;
  final Color appBarBgColor;
  final Color bgColor;
  final String? title;
  final bool centerTitle;
  final EdgeInsets padding;
  final VoidCallback? onBackButtonPressed;
  final List<Widget>? actions;

  const BackBoxWithActions({
    super.key,
    required this.body,
    this.backButtonColor = kPrimaryBlackColor,
    this.elevation = 0.0,
    this.leadingWidth = 48.0,
    this.scrolledUnderElevation = 0.0,
    this.appBarBgColor = Colors.white,
    this.bgColor = Colors.white,
    this.onBackButtonPressed,
    this.title,
    this.centerTitle = false,
    this.padding = const EdgeInsets.only(bottom: 20, left: 0, right: 0),
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: key,
      appBar: AppBar(
        elevation: elevation,
        backgroundColor: appBarBgColor,
        leadingWidth: leadingWidth,
        leading: IconButton(
          icon: SvgPicture.asset(
            'assets/svgs/arrow-left.svg',
            semanticsLabel: 'Back Button AppBar',
            height: 14.0,
          ),
          color: backButtonColor,
          onPressed: onBackButtonPressed ?? () => Navigator.pop(context),
        ),
        actions: actions ?? [],
      ),
      backgroundColor: bgColor,
      body: SafeArea(child: body),
    );
  }
}
