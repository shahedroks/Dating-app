import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/ui/screens/onboarding/interest_choice.dart';
import 'package:tutoke_app/ui/widgets/papers/onboarding_paper.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:tutoke_app/util/constants/demographics_choices.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

class Gender extends StatefulWidget {
  const Gender({super.key});

  @override
  State<Gender> createState() => _GenderState();
}

class _GenderState extends State<Gender> {
  String? selectedGender;

  @override
  void initState() {
    super.initState();
    final selectedGender =
        Provider.of<UserProvider>(context, listen: false).gender;
  }

  void setSelectedGender(String? value) {
    setState(() {
      if (selectedGender == value) {
        // If the selected gender is clicked again, deselect it
        selectedGender = '';
      } else {
        // Otherwise, select the clicked gender
        selectedGender = value;
      }
      // TODO: REMOVE DEBUG PRINT
      // debugPrint('Selected Gender: $selectedGender');
    });
  }

// Check if the user meets the requirements to proceed
  bool isContinueDisabled() {
    return selectedGender == null || selectedGender!.isEmpty;
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingPaper(
      title: 'I am a ... ✨',
      description: 'Authenticity is key to meaningful connections.',
      body: genderBody(selectedGender, setSelectedGender, genderChoices),
      onContinuePressed: isContinueDisabled()
          ? () {}
          : () {
              // Update the gender in the provider
              Provider.of<UserProvider>(context, listen: false).setUser(
                gender: selectedGender,
              );

              debugPrintCustom('API Selected Gender: $selectedGender');
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const InterestChoice()),
              );
            },
    );
  }
}

Widget genderBody(
  String? selectedGender,
  Function(String?) setSelectedGender,
  List<String> genderChoices,
) {
  return Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: genderChoices.map((gender) {
        bool isSelected = gender == selectedGender;
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: OutlinedButton(
            onPressed: () {
              setSelectedGender(gender);
            },
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              backgroundColor: isSelected ? kPrimaryBlackColor : null,
              foregroundColor: isSelected ? Colors.white : kPrimaryBlackColor,
              side: const BorderSide(color: kPrimaryBlackColor),
            ),
            child: Text(
              gender,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                fontFamily: 'Inter',
              ),
            ),
          ),
        );
      }).toList(),
    ),
  );
}
