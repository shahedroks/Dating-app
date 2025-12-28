// relationship_goals_modal.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/controllers/profile_controller.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/ui/components/buttons/solid_button.dart';
import 'package:tutoke_app/ui/screens/settings_privacy/widgets/modals/component/modal_header.dart';
import 'package:tutoke_app/ui/widgets/preference_widget_slider.dart';
import 'package:tutoke_app/ui/widgets/choice_chips/components/choice_chip_selector.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:tutoke_app/util/constants/lifestyle_choices.dart';

class LifestyleModal extends StatefulWidget {
  final VoidCallback? onUpdate;

  const LifestyleModal({super.key, this.onUpdate});

  @override
  State<LifestyleModal> createState() => _LifestyleModal();
}

class _LifestyleModal extends State<LifestyleModal> {
  late List<String> selectedPet;
  late List<String> selectedWorkout;
  late List<String> selectedDrinking;
  late List<String> selectedSmoking;

  void initState() {
    super.initState();
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    selectedPet = userProvider.pet != null ? [userProvider.pet!] : [];
    selectedWorkout =
        userProvider.workout != null ? [userProvider.workout!] : [];
    selectedDrinking =
        userProvider.drinking != null ? [userProvider.drinking!] : [];
    selectedSmoking =
        userProvider.smoking != null ? [userProvider.smoking!] : [];
  }

  void _handlePetSelection(List<String> selectedChoices) {
    setState(() {
      selectedPet = selectedChoices;
    });
  }

  void _handleWorkoutSelection(List<String> selectedChoices) {
    setState(() {
      selectedWorkout = selectedChoices;
    });
  }

  void _handleDrinkingSelection(List<String> selectedChoices) {
    setState(() {
      selectedDrinking = selectedChoices;
    });
  }

  void _handleSmokingSelection(List<String> selectedChoices) {
    setState(() {
      selectedSmoking = selectedChoices;
    });
  }

  @override
  Widget build(BuildContext context) {
    final ProfileController profileController =
        ProfileController(Provider.of(context, listen: false));

    Future<void> _saveLifestyle() async {
      final lifestyleData = {
        'pet': selectedPet.join(','),
        'workout': selectedWorkout.join(','),
        'drinking': selectedDrinking.join(','),
        'smoking': selectedSmoking.join(','),
      };

      await profileController.updateLifestyle(context, lifestyleData);
      if (widget.onUpdate != null) {
        widget.onUpdate!();
      }
      Navigator.pop(context);
    }

    return Container(
      constraints: const BoxConstraints(maxHeight: 500),
      child: Center(
        child: SingleChildScrollView(
          child: Column(
            children: <Widget>[
              const ModalHeader(title: 'Lifestyle'),
              buildChoiceChipSection(
                title: 'Pet',
                choices: petChoices,
                onSelectionChanged: _handlePetSelection,
                initiallySelectedChoices: selectedPet,
              ),
              buildChoiceChipSection(
                title: 'Workout',
                choices: workoutChoices,
                onSelectionChanged: _handleWorkoutSelection,
                initiallySelectedChoices: selectedWorkout,
                isMultipleSelection: false,
              ),
              buildChoiceChipSection(
                title: 'Drinking',
                choices: drinkingChoices,
                onSelectionChanged: _handleDrinkingSelection,
                initiallySelectedChoices: selectedDrinking,
                isMultipleSelection: false,
              ),
              buildChoiceChipSection(
                title: 'Smoking',
                choices: smokingChoices,
                onSelectionChanged: _handleSmokingSelection,
                initiallySelectedChoices: selectedSmoking,
                isMultipleSelection: false,
              ),
              const SizedBox(height: 26.0),
              SolidButton(
                textColor: kWhiteColor,
                fgColor: kPrimaryColor,
                bgColor: kPrimaryColor,
                padding:
                    const EdgeInsets.symmetric(vertical: 18, horizontal: 64),
                onPressed: () => _saveLifestyle(),
                text: 'Save',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget buildChoiceChipSection({
  required String title,
  required List<String> choices,
  required Function(List<String>) onSelectionChanged,
  List<String> initiallySelectedChoices = const [],
  bool isMultipleSelection = false,
}) {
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

Widget buildSliderSection({
  required String title,
  required Color textColor,
  required double initialValue,
  required double maxValue,
  required double minValue,
  required int divisions,
  required String unit,
  required Color valueIndicatorTextColor,
  required Color activeColor,
  required ValueChanged<double> onChanged,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      PreferenceSliderWidget(
        title: title,
        textColor: textColor,
        initialValue: initialValue,
        maxValue: maxValue,
        minValue: minValue,
        divisions: divisions,
        unit: unit,
        valueIndicatorTextColor: valueIndicatorTextColor,
        activeColor: activeColor,
        onChanged: onChanged,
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
