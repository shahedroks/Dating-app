import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/ui/screens/onboarding/full_name.dart';
import 'package:tutoke_app/ui/widgets/papers/onboarding_paper.dart';
import 'package:tutoke_app/ui/components/outlined_input.dart';

class PhoneNumber extends StatefulWidget {
  // This is a reusable component, that has been used in the ONBOARDING and the
  // SETTINGSANDPRIVACY sections. The defaultOnContinuePressed is for the ONBOARDING
  // PROCESS and the onContinuePressed is for the field update...
  final Future<void> Function(
          GlobalKey<FormState> formKey, TextEditingController textController)?
      onContinuePressed;
  final String continueButtonText;

  const PhoneNumber(
      {super.key, this.onContinuePressed, this.continueButtonText = "Save"});

  @override
  State<PhoneNumber> createState() => _PhoneNumberState();
}

class _PhoneNumberState extends State<PhoneNumber> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>(); // form key
  late TextEditingController
      _textController; // get what user types in a controller
  final _phoneNumberRegex = RegExp(
      r'^\s*(?:\+?(\d{1,3}))?[-. (]*(\d{3})[-. )]*(\d{3})[-. ]*(\d{4})(?: *x(\d+))?\s*$'); // regex for phone number

  @override
  void initState() {
    super.initState();
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    _textController = TextEditingController(text: userProvider.phone ?? '');
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingPaper(
      title: 'My Phone Number is',
      description:
          'Share your phone number so that we can notify you in case of emergency',
      body: phoneNumberBody(),
      continueButtonText: widget.continueButtonText,
      onContinuePressed: widget.onContinuePressed != null
          ? () => widget.onContinuePressed!(_formKey, _textController)
          : defaultOnContinuePressed,
    );
  }

  void defaultOnContinuePressed() {
    if (_formKey.currentState!.validate()) {
      // Update the phone number in the provider
      Provider.of<UserProvider>(context, listen: false).setUser(
        phone: _textController.text,
      );
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const FullName()),
      );
    }
  }

  OutlinedInput phoneNumberBody() {
    return OutlinedInput(
      formKey: _formKey,
      textController: _textController,
      labelText: 'Phone Number',
      onFieldSubmitted: (value) {
        _formKey.currentState?.validate();
      },
      validator: (value) {
        if (value!.isEmpty) {
          return 'Please Enter a Phone Number';
        } else if (!_phoneNumberRegex.hasMatch(value)) {
          return 'Invalid Phone Number';
        }
        return null;
      },
    );
  }
}
