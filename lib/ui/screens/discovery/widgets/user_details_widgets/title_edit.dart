import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tutoke_app/util/constants/colors.dart';

class TitleWidget extends StatelessWidget {
  final String title;
  final Color titleColor;
  final String editIcon;
  final VoidCallback? onEdit;

  const TitleWidget({
    super.key,
    required this.title,
    this.titleColor = kDarkBlackColor,
    this.editIcon = 'assets/svgs/edit-pencil.svg',
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            color: titleColor,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w700,
            fontSize: 22.0,
          ),
        ),
        if (onEdit != null)
          InkWell(
            onTap: onEdit,
            radius: 40,
            child: SvgPicture.asset(
              editIcon,
              height: 20,
              width: 20,
            ),
          )
      ],
    );
  }
}
