import 'package:flutter/material.dart';
import 'package:tutoke_app/ui/components/sliders/slider.dart';
import 'package:tutoke_app/util/constants/colors.dart';

class PreferenceSliderWidget extends StatefulWidget {
  final double initialValue;
  final double maxValue;
  final double minValue;
  final int divisions;
  final String unit;
  final Function(double) onChanged;
  final String title;
  final Color textColor;
  final Color valueIndicatorTextColor;
  final Color activeColor;

  const PreferenceSliderWidget({
    super.key,
    required this.initialValue,
    required this.maxValue,
    required this.minValue,
    required this.divisions,
    required this.unit,
    required this.onChanged,
    this.title = "Slider Title",
    this.textColor = kPrimaryBlackColor,
    this.activeColor = kDarkBlackColor,
    this.valueIndicatorTextColor = Colors.white,
  });

  @override
  State<PreferenceSliderWidget> createState() => _PreferenceSliderWidget();
}

class _PreferenceSliderWidget extends State<PreferenceSliderWidget> {
  late double _userValue;

  @override
  void initState() {
    super.initState();
    _userValue = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // ===== TITLE AND VALUE =====
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              widget.title,
              style: TextStyle(
                color: widget.textColor,
                fontSize: 16,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '${_userValue.round()} ${widget.unit}',
              style: TextStyle(
                color: widget.textColor,
                fontSize: 16,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12.0),
        // ===== SLIDER widget =====
        SliderWidget(
          initialValue: _userValue,
          maxValue: widget.maxValue,
          minValue: widget.minValue,
          divisions: widget.divisions,
          unit: widget.unit,
          valueIndicatorTextColor: widget.valueIndicatorTextColor,
          activeColor: widget.activeColor,
          onChanged: (value) {
            setState(() {
              _userValue = value;
              widget.onChanged(value);
            });
          },
        ),
      ],
    );
  }
}
