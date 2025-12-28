import 'package:flutter/material.dart';
import 'package:tutoke_app/util/constants/colors.dart';

class Chips extends StatelessWidget {
  final Map<String, String> chips;
  final Color borderColor;
  final bool selected;
  final Color textColor;
  final Color bgColor;

  const Chips({
    super.key,
    required this.chips,
    this.selected = false,
    this.borderColor = Colors.transparent,
    this.textColor = kWhiteColor,
    this.bgColor = kChipPrimaryColor,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8.0,
      runSpacing: 12.0,
      children: chips.entries.where((entry) => entry.key.isNotEmpty).map(
        (MapEntry<String, String> entry) {
          final chip = entry.key;
          // final svgPath = entry.value.toString();

          return IntrinsicWidth(
            child: Container(
              alignment: Alignment.center,
              height: 35,
              decoration: ShapeDecoration(
                color: bgColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
                child: Row(
                  children: [
                    // TODO: FIX IMAGES INDICATOR
                    // SvgPicture.asset(svgPath),
                    // const Gap(8), // Add spacing between SVG and text
                    Text(
                      chip,
                      style: TextStyle(
                        color: textColor,
                        fontSize: 16.0,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ).toList(),
    );
  }
}
