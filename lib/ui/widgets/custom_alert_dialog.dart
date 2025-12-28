import 'package:flutter/material.dart';

class CustomAlertDialog extends StatelessWidget {
  final Widget? title;
  final EdgeInsetsGeometry? titlePadding;
  final Widget? content;
  final EdgeInsetsGeometry? contentPadding;
  final List<Widget>? actions;
  final EdgeInsetsGeometry? actionsPadding;
  final MainAxisAlignment? actionsMainAxisAlignment;
  final Color? backgroundColor;
  final double? elevation;
  final ShapeBorder? shape;
  final Clip clipBehavior;

  const CustomAlertDialog({
    super.key,
    this.title,
    this.titlePadding = const EdgeInsets.only(top: 43.0, bottom: 32.0),
    this.content,
    this.contentPadding =
        const EdgeInsets.only(top: 0.0, bottom: 40.0, left: 43.0, right: 43.0),
    this.actions,
    this.actionsPadding = const EdgeInsets.only(top: 0.0, bottom: 43.0),
    this.backgroundColor,
    this.elevation,
    this.shape,
    this.clipBehavior = Clip.none,
    this.actionsMainAxisAlignment,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Center(
        child: title,
      ),
      titlePadding: titlePadding,
      content: content,
      contentPadding: contentPadding,
      actions: actions,
      actionsPadding: actionsPadding,
      actionsAlignment: actionsMainAxisAlignment ?? MainAxisAlignment.center,
      actionsOverflowAlignment: OverflowBarAlignment.center,
      backgroundColor: backgroundColor,
      elevation: elevation,
      shape: shape,
      clipBehavior: clipBehavior,
    );
  }
}
