import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/controllers/profile_controller.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/services/api_service.dart';
import 'package:tutoke_app/ui/widgets/preference_widget_slider.dart';
import 'package:tutoke_app/ui/screens/discovery/screens/user_main.dart';
import 'package:tutoke_app/ui/widgets/papers/onboarding_paper.dart';
import 'package:tutoke_app/ui/components/sliders/range_slider.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

class NearbyPreference extends StatefulWidget {
  final bool
      isRegistration; // Add a flag to determine if it's for registration or update

  const NearbyPreference({super.key, this.isRegistration = false});

  @override
  State<NearbyPreference> createState() => _NearbyPreferenceState();
}

class _NearbyPreferenceState extends State<NearbyPreference> {
  late RangeValues _ageRange;
  late double _distanceValue;
  late ProfileController _profileController;

  @override
  void initState() {
    super.initState();
    final userProvider = Provider.of<UserProvider>(context, listen: false);

    // Fetch values from provider and handle null or out-of-range values safely
    // Clamping ensures that the values provided to the RangeSlider are always
    // valid and within the allowed range.
    final double minAge =
        (userProvider.prefAgeMin?.toDouble() ?? 20).clamp(18.0, 100.0);
    final double maxAge =
        (userProvider.prefAgeMax?.toDouble() ?? 36).clamp(32.0, 100.0);

    _ageRange = RangeValues(minAge, maxAge);
    _distanceValue = userProvider.prefDistance ?? 10;

    _profileController = ProfileController(userProvider);
  }

  @override
  Widget build(BuildContext context) {
    final ProfileController profileController =
        ProfileController(Provider.of<UserProvider>(context, listen: false));
    return OnboardingPaper(
      title: widget.isRegistration
          ? 'Find matches nearby 📍'
          : 'Update your match preferences 📍',
      description: widget.isRegistration
          ? 'Select your preferred distance range to discover matches conveniently. We\'ll help you find love close by with regard to selected age.'
          : 'Update your preferred distance and age range to better match your preferences.',
      body: Column(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              PreferenceSliderWidget(
                title: 'Distance Preference',
                valueIndicatorTextColor: Colors.white,
                activeColor: kDarkBlackColor,
                initialValue: _distanceValue,
                maxValue: 90,
                minValue: 0,
                divisions: 100,
                unit: 'km',
                onChanged: (value) {
                  setState(() {
                    _distanceValue = value;
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 24.0),
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Age Preference',
                    style: TextStyle(
                      color: kPrimaryBlackColor,
                      fontSize: 16,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '${_ageRange.start.round()} - ${_ageRange.end.round()} years',
                    style: const TextStyle(
                      color: kPrimaryBlackColor,
                      fontSize: 14,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12.0),
              RangeSliderWidget(
                initialRangeValues: _ageRange,
                unit: 'yrs',
                minValue: 18.0,
                maxValue: 100.0,
                divisions: 100,
                onChanged: (values) {
                  setState(() {
                    _ageRange = values;
                  });
                },
              ),
            ],
          )
        ],
      ),
      onContinuePressed: () async {
        try {
          final prefData = {
            'prefDistance': _distanceValue,
            'prefAgeMin': _ageRange.start.round(),
            'prefAgeMax': _ageRange.end.round(),
          };

          // Update the preferences in the provider
          Provider.of<UserProvider>(context, listen: false).setUser(
            prefDistance: _distanceValue,
            prefAgeMin: _ageRange.start.round(),
            prefAgeMax: _ageRange.end.round(),
          );

          // Determine next action based on registration or update
          //
          if (widget.isRegistration) {
            try {
              await ApiService.sendRegistrationData(context);
              if (!context.mounted) return;

              await _profileController.fetchMyProfile(context);
              if (!context.mounted) return;
            } catch (error) {
              debugPrintCustom('Error sending location data: $error');
            }

            if (!context.mounted) return;

            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const UserMain()),
            );
          } else {
            try {
              await profileController.updatePreferences(context, prefData);
            } catch (error) {
              debugPrintCustom('Error updating preferences: $error');
            }

            if (!context.mounted) return;
            // TODO: Perform refetching of the data feeds in the swiper page
            // If updating preferences, simply show success message
            Fluttertoast.showToast(
              msg: 'Preferences updated successfully',
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
              backgroundColor: Colors.black,
              fontSize: 16,
            );
            Navigator.pop(context, true);
          }
        } catch (error) {
          // Handle errors and display a message to the user
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(error.toString()),
            ),
          );
        }
      },
    );
  }
}
