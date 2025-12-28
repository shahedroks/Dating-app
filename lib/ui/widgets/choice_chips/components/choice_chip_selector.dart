import 'package:flutter/material.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

class ChoiceChipSelector extends StatefulWidget {
  final List<String> choices;
  final Function(List<String>) onSelectionChanged;
  final List<String> initiallySelectedChoices;
  final bool isTitle;
  final String title;
  final Color borderColor;
  final Color titleColor;
  final bool isMultipleSelection;

  const ChoiceChipSelector({
    super.key,
    required this.choices,
    required this.onSelectionChanged,
    required this.initiallySelectedChoices,
    required this.title,
    this.isTitle = false,
    this.borderColor = kPrimaryBlackColor,
    this.titleColor = kPrimaryBlackColor,
    this.isMultipleSelection = false,
  });

  @override
  State<ChoiceChipSelector> createState() => _ChoiceChipSelectorState();
}

class _ChoiceChipSelectorState extends State<ChoiceChipSelector> {
  late List<String> selectedChoices;

  @override
  void initState() {
    super.initState();
    selectedChoices = widget.initiallySelectedChoices;
  }

  void _selectChoice(String choice) {
    setState(() {
      if (widget.isMultipleSelection) {
        // For multiple selection, toggle the choice
        if (selectedChoices.contains(choice)) {
          selectedChoices.remove(choice);
        } else {
          selectedChoices.add(choice);
        }
      } else {
        // For single selection, enable deselection
        if (selectedChoices.contains(choice)) {
          selectedChoices.clear();
        } else {
          selectedChoices.clear();
          selectedChoices.add(choice);
        }
      }
      widget.onSelectionChanged(selectedChoices);
      debugPrintCustom('Selected ${widget.title}: $selectedChoices');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.isTitle)
          Text(
            widget.title,
            style: TextStyle(
              color: widget.titleColor,
              fontSize: 16,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w600,
            ),
          ),
        if (widget.isTitle) const SizedBox(height: 8.0),
        Wrap(
          spacing: 8.0,
          runSpacing: 2.0,
          children: widget.choices.map((String choice) {
            final bool isSelected = selectedChoices.contains(choice);
            return ChoiceChip(
              label: Text(choice),
              labelStyle: TextStyle(
                color: isSelected ? kWhiteColor : kPrimaryBlackColor,
                fontSize: 14,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w400,
              ),
              labelPadding:
                  const EdgeInsets.symmetric(horizontal: 8.0, vertical: 0.5),
              selected: isSelected,
              selectedColor: kPrimaryBlackColor,
              showCheckmark: false,
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(100),
              ),
              side: BorderSide(
                color: isSelected ? Colors.white : widget.borderColor,
              ),
              onSelected: (selected) {
                _selectChoice(choice);
              },
            );
          }).toList(),
        ),
      ],
    );
  }
}
