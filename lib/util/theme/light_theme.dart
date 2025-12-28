import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tutoke_app/util/constants/colors.dart';

ThemeData lightTheme = ThemeData.light().copyWith(
  // ============= Text =============
  textTheme: GoogleFonts.interTextTheme(ThemeData.light().textTheme),

  brightness: Brightness.light,

  colorScheme: const ColorScheme.light(
    background: Colors.white,
    primary: kPrimaryColor,
    secondary: kPrimaryBlackColor,
  ),

  scaffoldBackgroundColor: Colors.white,

  // ============= Elevated button =============
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      elevation: 0.0,
      backgroundColor: kPrimaryBlackColor,
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 32),
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Colors.white, width: 1.5),
        borderRadius: BorderRadius.circular(100),
      ),
    ).copyWith(
      overlayColor:
          MaterialStateProperty.all(kPrimaryBlackColor), // Custom splash color
    ),
  ),

  //  ========== SLIDER ==========
  sliderTheme: SliderThemeData(
    activeTrackColor: kDarkBlackColor,
    inactiveTrackColor: kLightGreyColor,
    rangeValueIndicatorShape: const PaddleRangeSliderValueIndicatorShape(),
    thumbColor: kDarkBlackColor,
    overlayColor: kPrimaryColor,
    trackShape: CustomSliderTrackShape(),
    thumbShape: const CustomSliderThumbShape(),
    overlayShape: SliderComponentShape.noOverlay,
    rangeTrackShape: CustomRangeSliderTrackShape(),
  ),
);

// This is because the track makes room for the thumb and overlay. These centers
// are centered on the track, so when they are all the way left or all the way right,
// they go off the track. You can override the track shape:
// ======= SLIDER =======
class CustomSliderTrackShape extends RoundedRectSliderTrackShape {
  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final double? trackHeight = sliderTheme.trackHeight;
    final double trackLeft = offset.dx;
    final double trackTop =
        offset.dy + (parentBox.size.height - trackHeight!) / 2;
    final double trackWidth = parentBox.size.width;
    return Rect.fromLTWH(trackLeft, trackTop, trackWidth, trackHeight);
  }
}

class CustomSliderThumbShape extends RoundSliderThumbShape {
  const CustomSliderThumbShape({super.enabledThumbRadius = 10.0});

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter labelPainter,
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required double value,
    required double textScaleFactor,
    required Size sizeWithOverflow,
  }) {
    super.paint(context,
        center.translate(-(value - 0.5) / 0.5 * enabledThumbRadius, 0.0),
        activationAnimation: activationAnimation,
        enableAnimation: enableAnimation,
        isDiscrete: isDiscrete,
        labelPainter: labelPainter,
        parentBox: parentBox,
        sliderTheme: sliderTheme,
        textDirection: textDirection,
        value: value,
        textScaleFactor: textScaleFactor,
        sizeWithOverflow: sizeWithOverflow);
  }
}

class CustomSliderOverlayShape extends RoundSliderOverlayShape {
  final double thumbRadius;
  const CustomSliderOverlayShape({this.thumbRadius = 10.0});

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter labelPainter,
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required double value,
    required double textScaleFactor,
    required Size sizeWithOverflow,
  }) {
    super.paint(
        context, center.translate(-(value - 0.5) / 0.5 * thumbRadius, 0.0),
        activationAnimation: activationAnimation,
        enableAnimation: enableAnimation,
        isDiscrete: isDiscrete,
        labelPainter: labelPainter,
        parentBox: parentBox,
        sliderTheme: sliderTheme,
        textDirection: textDirection,
        value: value,
        textScaleFactor: textScaleFactor,
        sizeWithOverflow: sizeWithOverflow);
  }
}

// ======= RANGE SLIDER =======
class CustomRangeSliderTrackShape extends RoundedRectRangeSliderTrackShape {
  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final double? trackHeight = sliderTheme.trackHeight;
    final double trackLeft = offset.dx;
    final double trackTop =
        offset.dy + (parentBox.size.height - trackHeight!) / 2;
    final double trackWidth = parentBox.size.width;
    return Rect.fromLTWH(trackLeft, trackTop, trackWidth, trackHeight);
  }
}
