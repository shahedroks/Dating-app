import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/ui/screens/onboarding/self_photos.dart';
import 'package:tutoke_app/ui/widgets/choice_chips/components/choice_chip_selector.dart';
import 'package:tutoke_app/ui/widgets/papers/onboarding_paper.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:tutoke_app/util/constants/interests_choices.dart';

class InterestChoice extends StatefulWidget {
  const InterestChoice({super.key});

  @override
  State<InterestChoice> createState() => _InterestChoiceState();
}

class _InterestChoiceState extends State<InterestChoice> {
  List<String> selectedChoices = [];

  @override
  void initState() {
    super.initState();
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    selectedChoices = List<String>.from(userProvider.interests ?? []);
  }

  void _onSelectionChanged(List<String> newSelectedChoices) {
    setState(() {
      selectedChoices = newSelectedChoices;
    });
  }

  void _onContinuePressed(BuildContext context) {
    if (selectedChoices.length >= 5) {
      // TODO: Remove
      // Debug print the list of selected choices
      // debugPrint('Selected Choices: $selectedChoices');

      // Update the selected interests in the provider
      Provider.of<UserProvider>(context, listen: false).setUser(
        interests: selectedChoices,
      );

      // Proceed to the next screen
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const SelfPhotos()),
      );
    } else {
      // Show a message or perform an action indicating that at least five choices must be selected
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 4.0),
          showCloseIcon: true,
          content: Text('Please select at least Five choices.'),
        ),
      );
    }
  }

  String _getContinueButtonText() {
    if (selectedChoices.length >= 5) {
      return 'Continue';
    } else {
      return 'Select ${5 - selectedChoices.length} more';
    }
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingPaper(
      title: 'Discover like minded people ... 🤗',
      description:
          'Share your interests, passion and hobbies. We’ll connect you with the people who share your enthusiasm.',
      body: ChoiceChipSelector(
        title: '',
        isTitle: false,
        choices: interestChoices, // Your list of available interests
        onSelectionChanged: _onSelectionChanged,
        initiallySelectedChoices: selectedChoices,
        isMultipleSelection: true,
        borderColor: kLightGreyColor,
      ),
      continueButtonText: _getContinueButtonText(),
      onContinuePressed: () {
        _onContinuePressed(context);
      },
    );
  }
}
