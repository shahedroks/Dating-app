import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/controllers/profile_controller.dart';
import 'package:tutoke_app/enums/relationship_goal_enum.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/ui/components/buttons/solid_button.dart';
import 'package:tutoke_app/ui/screens/settings_privacy/widgets/modals/component/modal_header.dart';
import 'package:tutoke_app/ui/widgets/choice_chips/components/choice_chip_selector.dart';
import 'package:tutoke_app/util/constants/colors.dart';

class RelationshipGoalsModal extends StatefulWidget {
  final VoidCallback? onUpdate;

  const RelationshipGoalsModal({super.key, this.onUpdate});

  @override
  State<RelationshipGoalsModal> createState() => _RelationshipGoalsModalState();
}

class _RelationshipGoalsModalState extends State<RelationshipGoalsModal> {
  late List<RelationshipGoal> selectedRelations;

  final List<RelationshipGoal> relationChoices = RelationshipGoal.values;

  @override
  void initState() {
    super.initState();
    selectedRelations = _initializeSelectedGoals();
  }

  List<RelationshipGoal> _initializeSelectedGoals() {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final goalString = userProvider.lookingFor;

    if (goalString != null && goalString.isNotEmpty) {
      final selectedGoal = RelationshipGoalExtension.fromString(goalString);
      return selectedGoal != null ? [selectedGoal] : [];
    }

    return []; // No goal selected
  }

  RelationshipGoal? _getRelationshipGoalFromChoice(String choice) {
    try {
      return RelationshipGoal.values
          .firstWhere((goal) => goal.description == choice);
    } catch (e) {
      return null; // Handle the case where the choice is not found
    }
  }

  // Single choice function
  void _handleRelationSelection(List<String> selectedChoices) {
    setState(() {
      selectedRelations = selectedChoices
          .map((choice) => _getRelationshipGoalFromChoice(choice))
          .whereType<RelationshipGoal>() // Filter out null values
          .toList();
    });
  }

  Future<void> _saveSelectedRelationGoals(
      ProfileController profileController) async {
    await profileController.updateRelationshipGoal(context, selectedRelations);

    if (widget.onUpdate != null) {
      widget.onUpdate!(); // Call the callback
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final ProfileController profileController =
        ProfileController(Provider.of<UserProvider>(context, listen: false));

    return Container(
      constraints: const BoxConstraints(minHeight: 200),
      child: Center(
        child: Column(
          children: <Widget>[
            const ModalHeader(title: 'Relationship Goals'),
            ChoiceChipSelector(
              title: 'Relationship Status',
              choices: relationChoices.map((goal) => goal.description).toList(),
              onSelectionChanged: _handleRelationSelection,
              initiallySelectedChoices:
                  selectedRelations.map((goal) => goal.description).toList(),
            ),
            const SizedBox(height: 20.0),
            SolidButton(
              textColor: kWhiteColor,
              fgColor: kWhiteColor,
              bgColor: kPrimaryColor,
              padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 64),
              onPressed: () => _saveSelectedRelationGoals(profileController),
              text: 'Save',
              textStyle: const TextStyle(fontWeight: FontWeight.w400),
            ),
          ],
        ),
      ),
    );
  }
}
