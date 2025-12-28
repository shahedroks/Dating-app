import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/controllers/profile_controller.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/ui/components/buttons/solid_button.dart';
import 'package:tutoke_app/ui/screens/settings_privacy/widgets/modals/component/modal_header.dart';
import 'package:tutoke_app/ui/widgets/choice_chips/components/choice_chip_selector.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:tutoke_app/util/constants/interests_choices.dart';

class InterestsModal extends StatefulWidget {
  final VoidCallback? onUpdate;
  const InterestsModal({super.key, this.onUpdate});

  @override
  State<InterestsModal> createState() => _InterestsModalState();
}

class _InterestsModalState extends State<InterestsModal> {
  late List<String> selectedInterests;

  void initState() {
    super.initState();
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    selectedInterests = userProvider.interests ?? [];
  }

  void _handleInterestSelection(List<String> selectedChoices) {
    setState(() {
      selectedInterests = selectedChoices;
    });
  }

  Future<void> _saveInterests(ProfileController profileController) async {
    final interestData = selectedInterests.join(',');
    await profileController.updateInterests(context, interestData);

    if (widget.onUpdate != null) {
      widget.onUpdate!();
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final ProfileController profileController =
        ProfileController(Provider.of<UserProvider>(context, listen: false));

    return Center(
      child: Column(
        children: <Widget>[
          buildChoiceChipSection(
            title: 'Interests',
            choices: List<String>.from(interestChoices),
            onSelectionChanged: _handleInterestSelection,
            initiallySelectedChoices: selectedInterests,
            isMultipleSelection: true,
          ),
          const SizedBox(height: 26.0),
          SolidButton(
            textColor: kWhiteColor,
            fgColor: kWhiteColor,
            bgColor: kPrimaryColor,
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 64),
            onPressed: () => _saveInterests(profileController),
            text: 'Save',
          ),
        ],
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
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      ModalHeader(title: title),
      ChoiceChipSelector(
        title: title,
        choices: choices,
        onSelectionChanged: onSelectionChanged,
        initiallySelectedChoices: initiallySelectedChoices,
        isMultipleSelection: isMultipleSelection,
      ),
    ],
  );
}
