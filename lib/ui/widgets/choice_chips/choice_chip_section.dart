import 'package:flutter/material.dart';
import 'package:tutoke_app/ui/widgets/choice_chips/components/choice_chip_selector.dart';
import 'package:tutoke_app/util/constants/colors.dart';

class ChoiceChipSection extends StatelessWidget {
  final String title;
  final List<String> choices;
  final Function(List<String>) onSelectionChanged;
  final List<String> initiallySelectedChoices;
  final bool isMultipleSelection;

  const ChoiceChipSection({
    super.key,
    required this.title,
    required this.choices,
    required this.onSelectionChanged,
    this.initiallySelectedChoices = const [],
    this.isMultipleSelection = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ChoiceChipSelector(
          isTitle: true,
          title: title,
          choices: choices,
          onSelectionChanged: onSelectionChanged,
          initiallySelectedChoices: initiallySelectedChoices,
          isMultipleSelection: isMultipleSelection,
        ),
        const SizedBox(height: 16),
        const Divider(
          thickness: 1,
          color: kLightBlackColor,
          indent: 8,
          endIndent: 8,
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
