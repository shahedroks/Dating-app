import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/ui/screens/onboarding/gender.dart';
import 'package:tutoke_app/ui/widgets/papers/onboarding_paper.dart';
import 'package:tutoke_app/ui/components/outlined_input.dart';
import 'package:tutoke_app/util/constants/colors.dart';

class BirthDate extends StatefulWidget {
  // This component is used in ONBOARDING and SETTINGSANDPRIVACY sections
  final Future<void> Function(
          GlobalKey<FormState> formKey, TextEditingController textController)?
      onContinuePressed;
  final String continueButtonText;

  const BirthDate(
      {super.key, this.onContinuePressed, this.continueButtonText = "Save"});

  @override
  State<BirthDate> createState() => _BirthDateState();
}

class _BirthDateState extends State<BirthDate> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>(); // form key
  late TextEditingController
      _textController; // controller to capture user input
  DateTime? _pickedDate; // Track the selected date

  @override
  void initState() {
    super.initState();
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    _textController = TextEditingController(
      text: userProvider.dateOfBirth != null
          ? DateFormat('yyyy-MM-dd').format(userProvider.dateOfBirth!)
          : '',
    );
    _pickedDate = userProvider.dateOfBirth;
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingPaper(
      title: 'Let’s celebrate you 🎂',
      description:
          'Tell us your birthday. Your profile does not display your birthday. Only your age.',
      body: birthDateBody(),
      continueButtonText: widget.continueButtonText,
      onContinuePressed: widget.onContinuePressed != null
          ? () => widget.onContinuePressed!(_formKey, _textController)
          : defaultOnContinuePressed,
    );
  }

  void defaultOnContinuePressed() {
    if (_formKey.currentState!.validate()) {
      // Update the DoB in the provider
      if (_pickedDate != null) {
        Provider.of<UserProvider>(context, listen: false).setUser(
          dateOfBirth: _pickedDate,
        );
      }
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Gender()),
      );
    }
  }

  OutlinedInput birthDateBody() {
    return OutlinedInput(
      formKey: _formKey,
      textController: _textController,
      labelText: 'Birth Date',
      hintText: '2000-05-13',
      readOnly: true,
      keyboardType: TextInputType.number,
      suffixIcon: const Icon(color: kLightBlackColor, Icons.calendar_month),
      onFieldSubmitted: (value) {
        _formKey.currentState?.validate();
      },
      validator: (value) {
        if (value!.isEmpty) {
          return 'Please enter a valid date';
        }
        return null;
      },
      onTap: () {
        _selectDate();
      },
    );
  }

  Future<void> _selectDate() async {
    final DateTime currentDate = DateTime.now();
    final DateTime lastAllowedDate =
        DateTime.utc(currentDate.year - 16, currentDate.month, currentDate.day);
    DateTime? pickedDate = await showDatePicker(
      context: context,
      firstDate: DateTime(1970),
      lastDate: lastAllowedDate,
      initialDate:
          _pickedDate ?? lastAllowedDate, // Set initial date if available
    );

    if (pickedDate != null) {
      setState(() {
        _pickedDate = pickedDate;
        _textController.text = DateFormat('yyyy-MM-dd').format(_pickedDate!);
      });
    }
  }
}
