import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:tutoke_app/util/constants/colors.dart';

class Tag extends StatelessWidget {
  final String tagLabel; // The text displayed on the tag
  final String? tagIcon; // Optional icon path
  final double? tagIconHeight;
  final Color? tagFillColor; // Background color of the tag
  final Color? tagLabelColor; // Text color of the tag
  final Color? tagIconColor; // Icon color of the tag

  const Tag({
    super.key,
    required this.tagLabel,
    this.tagIcon,
    this.tagFillColor,
    this.tagLabelColor,
    this.tagIconHeight,
    this.tagIconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: tagFillColor ?? Colors.white,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (tagIcon != null && tagIcon!.isNotEmpty)
            SvgPicture.asset(
              tagIcon!,
              color: tagIconColor ?? kPrimaryBlackColor,
              semanticsLabel: 'Tag Icon',
              height: tagIconHeight ?? 24,
            ),
          if (tagIcon != null && tagIcon!.isNotEmpty) const Gap(8),
          Text(
            tagLabel,
            style: TextStyle(
              color: tagLabelColor ?? kPrimaryBlackColor,
              fontSize: 14,
              fontWeight: FontWeight.w500,
              fontFamily: 'Inter',
            ),
          ),
        ],
      ),
    );
  }
}
