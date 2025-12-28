import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tutoke_app/util/constants/colors.dart';

class ModalHeader extends StatelessWidget {
  final String? title;

  const ModalHeader({
    super.key,
    this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SvgPicture.asset(
          'assets/svgs/hold.svg',
          width: 54.0,
        ),
        if (title != null) const SizedBox(height: 40.0),
        Text(
          title ?? '',
          style: const TextStyle(
            color: kPrimaryBlackColor,
            fontSize: 23,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w600,
          ),
        ),
        if (title != null) const SizedBox(height: 20.0),
      ],
    );
  }
}
