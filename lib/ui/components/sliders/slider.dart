import 'package:flutter/material.dart';

class SliderWidget extends StatefulWidget {
  final double initialValue;
  final double maxValue;
  final double minValue;
  final int divisions;
  final String unit;
  final ValueChanged<double> onChanged;
  final Color valueIndicatorTextColor;
  final Color activeColor;

  const SliderWidget({
    super.key,
    required this.initialValue,
    required this.unit,
    required this.maxValue,
    required this.minValue,
    required this.divisions,
    required this.onChanged,
    required this.valueIndicatorTextColor,
    required this.activeColor,
  });

  @override
  State<SliderWidget> createState() => _SliderWidgetState();
}

class _SliderWidgetState extends State<SliderWidget> {
  late double _currentSliderValue;
  late String _currentSliderLabel;

  @override
  void initState() {
    super.initState();
    _currentSliderValue = widget.initialValue;
    _currentSliderLabel = '${widget.initialValue.round()} ${widget.unit}';
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SliderTheme(
            data: SliderTheme.of(context).copyWith(
              valueIndicatorTextStyle:
                  TextStyle(color: widget.valueIndicatorTextColor),
            ),
            child: Slider(
                activeColor: widget.activeColor,
                value: _currentSliderValue,
                min: widget.minValue,
                max: widget.maxValue,
                divisions: widget.divisions,
                label: _currentSliderLabel,
                onChanged: (double value) {
                  setState(() {
                    _currentSliderValue = value;
                    _currentSliderLabel = '${value.round()} ${widget.unit}';
                  });

                  // Call onChanged callback with updated value
                  widget.onChanged(_currentSliderValue);
                }),
          ),
        ),
      ],
    );
  }
}
