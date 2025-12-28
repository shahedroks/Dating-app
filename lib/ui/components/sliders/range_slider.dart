import 'package:flutter/material.dart';

class RangeSliderWidget extends StatefulWidget {
  final RangeValues initialRangeValues;
  final double maxValue;
  final double minValue;
  final int divisions;
  final String unit;
  final ValueChanged<RangeValues> onChanged;

  const RangeSliderWidget(
      {super.key,
      required this.initialRangeValues,
      required this.unit,
      required this.maxValue,
      required this.minValue,
      required this.divisions,
      required this.onChanged});

  @override
  State<RangeSliderWidget> createState() => _RangeSliderWidgetState();
}

class _RangeSliderWidgetState extends State<RangeSliderWidget> {
  late RangeValues _currentRangeValues;
  late String unit = widget.unit;
  late RangeLabels _currentRangeLabels = RangeLabels(
    '${_currentRangeValues.start.round()} $unit',
    '${_currentRangeValues.end.round()} $unit',
  );
  @override
  void initState() {
    super.initState();
    _currentRangeValues = widget.initialRangeValues;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(
                horizontal:
                    4.0), //TODO: fIX THE rangeThumbShape code in the light_theme
            child: RangeSlider(
              values: _currentRangeValues,
              min: widget.minValue,
              max: widget.maxValue,
              divisions: widget.divisions,
              labels: _currentRangeLabels,
              onChanged: (RangeValues values) {
                if (values.end - values.start >= 1) {
                  setState(() {
                    _currentRangeValues = values;
                    _currentRangeLabels = RangeLabels(
                      '${values.start.round()} yrs',
                      '${values.end.round()} yrs',
                    );
                  });

                  // Call onChanged callback with the updated values
                  widget.onChanged(_currentRangeValues);
                } else {
                  // Avoid updating values if the gap is less than 1
                  // You can also provide some feedback to the user here
                }
              },
            ),
          ),
        ),
      ],
    );
  }
}
