import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/ui/screens/onboarding/birth_date.dart';
import 'package:tutoke_app/ui/widgets/papers/onboarding_paper.dart';
import 'package:tutoke_app/ui/components/outlined_input.dart';

class FullName extends StatefulWidget {
  // This is a reusable component, that has been used in the ONBOARDING and the
  // SETTINGSANDPRIVACY sections. The defaultOnContinuePressed is for the ONBOARDING
  // PROCESS and the onContinuePressed is for the field update...
  final Future<void> Function(
          GlobalKey<FormState> formKey, TextEditingController textController)?
      onContinuePressed;

  const FullName({super.key, this.onContinuePressed});

  @override
  State<FullName> createState() => _FullNameState();
}

class _FullNameState extends State<FullName> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>(); // form key
  late TextEditingController
      _textController; // get what user types in a controller
  final _textRegex = RegExp(r'^[a-zA-Z]+$'); // regex for text

  @override
  void initState() {
    super.initState();
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    _textController = TextEditingController(text: userProvider.name ?? '');
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingPaper(
      title: 'Your dating identity 😎',
      description:
          'Create a unique nickname that represents you. It\'s how others will know and remember you.',
      body: fullNameBody(),
      continueButtonText:
          widget.onContinuePressed != null ? 'Save' : 'Continue',
      onContinuePressed: widget.onContinuePressed != null
          ? () => widget.onContinuePressed!(_formKey, _textController)
          : defaultOnContinuePressed,
    );
  }

  void defaultOnContinuePressed() {
    if (_formKey.currentState!.validate()) {
      // update the full name (nickname) in the provider
      Provider.of<UserProvider>(context, listen: false).setUser(
        name: _textController.text,
      );

      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const BirthDate()),
      );
      // print the full name from provider
      debugPrint(Provider.of<UserProvider>(context, listen: false).name);
    }
  }

  OutlinedInput fullNameBody() {
    return OutlinedInput(
      formKey: _formKey,
      textController: _textController,
      labelText: 'Nickname',
      maxLength: 25,
      hintText: 'Frosty',
      keyboardType: TextInputType.text,
      onFieldSubmitted: (value) {
        _formKey.currentState?.validate();
      },
      validator: (value) {
        if (value!.isEmpty) {
          return 'Please enter a nickname';
        } else if (!_textRegex.hasMatch(value)) {
          return 'Nickname should contain only letters';
        }
        return null;
      },
    );
  }
}
