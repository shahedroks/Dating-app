import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/controllers/profile_controller.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/ui/components/buttons/solid_button.dart';
import 'package:tutoke_app/ui/screens/settings_privacy/widgets/modals/component/modal_header.dart';
import 'package:tutoke_app/ui/widgets/preference_widget_slider.dart';
import 'package:tutoke_app/ui/widgets/choice_chips/choice_chip_section.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:tutoke_app/util/constants/demographics_choices.dart';

class DemographicsModal extends StatefulWidget {
  final VoidCallback? onUpdate;

  const DemographicsModal({super.key, this.onUpdate});

  @override
  State<DemographicsModal> createState() => _DemographicsModal();
}

class _DemographicsModal extends State<DemographicsModal> {
  late ScrollController _scrollController;
  late double _ageValue;
  late double _heightValue;
  List<String> selectedGender = [];
  List<String> selectedLanguages = [];
  List<String> selectedEducation = [];
  List<String> selectedReligion = [];

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    final userProvider = Provider.of<UserProvider>(context, listen: false);

    _ageValue = double.tryParse(userProvider.age?.toString() ?? '') ??
        32.0; // Default to 32 if null
    _heightValue = (double.tryParse(userProvider.height?.toString() ?? '') ??
                150.0) ==
            0
        ? 50.0
        : (double.tryParse(userProvider.height?.toString() ?? '') ??
            150.0); // checks also if value is below 50 which is minimum height.

    selectedReligion = userProvider.religion != null
        ? [userProvider.religion!]
        : ['Christian'];
    selectedGender = userProvider.gender != null ? [userProvider.gender!] : [];
    selectedLanguages = userProvider.languages ?? [];
    selectedEducation = userProvider.education ?? [];
  }

  void _handleGenderSelection(List<String> selectedChoices) {
    setState(() {
      selectedGender = selectedChoices;
    });
  }

  void _handleLanguagesSelection(List<String> selectedChoices) {
    setState(() {
      selectedLanguages = selectedChoices;
    });
  }

  void _handleEducationSelection(List<String> selectedChoices) {
    setState(() {
      selectedEducation = selectedChoices;
    });
  }

  void _handleReligionSelection(List<String> selectedChoices) {
    setState(() {
      selectedReligion = selectedChoices;
    });
  }

  @override
  Widget build(BuildContext context) {
    final ProfileController profileController =
        ProfileController(Provider.of<UserProvider>(context, listen: false));
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // TODO
      // Scroll to the relevant section based on the received identifier
      // For example, if the identifier is 'gender', scroll to the Gender section
      // You can adjust this logic based on your identifiers
      if (ModalRoute.of(context)?.settings.arguments == 'religion') {
        _scrollController.animateTo(
          // Calculate the offset to scroll to, you might need to adjust this value based on your UI
          0.0,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });

    Future<void> _saveDemographics() async {
      final demographicsData = {
        'age': _ageValue.toString(),
        'height': _heightValue == 50
            ? '0'
            : _heightValue.toString(), // Check if height is 50 and set it to 0
        'languages': selectedLanguages
            .join(','), // Convert list to comma-separated string
        'education': selectedEducation.join(','),
        'religion': selectedReligion.join(','),
        'gender': selectedGender.join(','),
      };
      await profileController.updateDemographics(context, demographicsData);
      if (widget.onUpdate != null) {
        widget.onUpdate!();
      }
      Navigator.pop(context);
    }

    return Container(
      constraints: const BoxConstraints(maxHeight: 600),
      child: Center(
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            children: <Widget>[
              const ModalHeader(title: 'Demographics'),
              ChoiceChipSection(
                title: 'Gender',
                choices: genderChoices,
                onSelectionChanged: _handleGenderSelection,
                initiallySelectedChoices: selectedGender,
              ),
              // buildSliderSection(
              //   title: 'Age',
              //   textColor: Colors.white,
              //   initialValue: _ageValue,
              //   maxValue: 100,
              //   minValue: 18,
              //   divisions: 100,
              //   unit: 'years',
              //   valueIndicatorTextColor: kPrimaryBlackColor,
              //   activeColor: kDirtyGreenColor,
              //   onChanged: (value) {
              //     setState(() {
              //       _ageValue = value;
              //     });
              //   },
              // ),
              buildSliderSection(
                title: 'Height',
                textColor: kPrimaryBlackColor,
                initialValue: _heightValue,
                maxValue: 250,
                minValue: 50,
                divisions: 250,
                unit: 'cm',
                valueIndicatorTextColor: kWhiteColor,
                activeColor: kPrimaryBlackColor,
                onChanged: (value) {
                  setState(() {
                    _heightValue = value;
                  });
                },
              ),
              ChoiceChipSection(
                title: 'Languages',
                choices: languageChoices,
                onSelectionChanged: _handleLanguagesSelection,
                initiallySelectedChoices: selectedLanguages,
                isMultipleSelection: true,
              ),
              ChoiceChipSection(
                title: 'Education',
                choices: educationChoices,
                onSelectionChanged: _handleEducationSelection,
                initiallySelectedChoices: selectedEducation,
                isMultipleSelection: true,
              ),
              ChoiceChipSection(
                title: 'Religion',
                choices: religionChoices,
                onSelectionChanged: _handleReligionSelection,
                initiallySelectedChoices: selectedReligion,
                isMultipleSelection: false,
              ),
              const SizedBox(height: 26.0),
              SolidButton(
                textColor: kWhiteColor,
                bgColor: kPrimaryColor,
                fgColor: kWhiteColor,
                padding:
                    const EdgeInsets.symmetric(vertical: 18, horizontal: 64),
                onPressed: () => _saveDemographics(),
                text: 'Save',
              ),
            ],
          ),
        ),
      ),
    );
  }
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
