import 'package:flutter/material.dart';
import 'package:tutoke_app/util/constants/colors.dart';

class UserDetailCard extends StatelessWidget {
  final List<Widget> children;
  final EdgeInsetsGeometry margin;
  final double borderRadius;
  final Color bgColor;
  final EdgeInsetsGeometry padding;
  final MainAxisAlignment mainAxisAlignment;
  final CrossAxisAlignment crossAxisAlignment;

  const UserDetailCard({
    super.key,
    required this.children,
    this.margin = const EdgeInsets.only(top: 5.0),
    this.borderRadius = 30.0,
    this.bgColor = kDetailCardBgColor,
    this.padding = const EdgeInsets.symmetric(vertical: 20.0, horizontal: 18.0),
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      width: double.infinity,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Padding(
        padding: padding,
        child: Column(
          mainAxisSize: MainAxisSize
              .min, // This will make the column's height as minimal as its children
          crossAxisAlignment: crossAxisAlignment,
          mainAxisAlignment: mainAxisAlignment,
          children: children,
        ),
      ),
    );
  }
}
