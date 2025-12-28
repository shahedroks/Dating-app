import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/controllers/profile_controller.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/ui/widgets/papers/onboarding_paper.dart';
import 'package:tutoke_app/ui/components/outlined_input.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

class BriefIntroduction extends StatefulWidget {
  final String continueButtonText;
  final VoidCallback? onUpdate;

  const BriefIntroduction({
    super.key,
    this.continueButtonText = "Save",
    this.onUpdate,
  });

  @override
  State<BriefIntroduction> createState() => _BriefIntroductionState();
}

class _BriefIntroductionState extends State<BriefIntroduction> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>(); // form key
  late TextEditingController
      _textController; // get what user types in a controller

  @override
  void initState() {
    super.initState();
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    _textController = TextEditingController(text: userProvider.about ?? '');
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ProfileController profileController =
        ProfileController(Provider.of<UserProvider>(context, listen: false));
    // TODO: WHILE THE KEYBOARD IS UP AND USED, INPUT OVERFLOW IS VISIBLE
    return OnboardingPaper(
      title: 'Brief introduction 📄',
      description:
          'Craft your intro: Personality, interests, what you seek. A captivating start ignites connections. Be unique. Your match awaits!',
      body: briefIntroBody(),
      continueButtonText: widget.continueButtonText,
      onContinuePressed: () async {
        if (_formKey.currentState!.validate()) {
          debugPrintCustom('User input ${_textController.text}');
          await profileController.updateAboutMe(context, _textController.text);
          if (widget.onUpdate != null) {
            widget.onUpdate!();
          }
          Navigator.pop(context);
        }
      },
    );
  }

  OutlinedInput briefIntroBody() {
    return OutlinedInput(
      formKey: _formKey,
      textController: _textController,
      labelText: '',
      maxLength: 255,
      maxLengthEnforcement: MaxLengthEnforcement.enforced,
      maxLines: 6,
      minLines: 5,
      hintText: 'I am outspoken ...',
      autofocus: true,
      keyboardType: TextInputType.multiline,
      onFieldSubmitted: (value) {
        _formKey.currentState?.validate();
      },
      validator: (value) {
        if (value!.isEmpty) {
          return 'Please enter a brief introduction....';
        } else if (value.length > 255) {
          return 'The brief must be less than 255 characters';
        }
        return null;
      },
    );
  }
}
