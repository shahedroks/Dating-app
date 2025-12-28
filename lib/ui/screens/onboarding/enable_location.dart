import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:tutoke_app/controllers/location_controller.dart';
import 'package:tutoke_app/ui/screens/onboarding/nearby_preference.dart';
import 'package:tutoke_app/ui/widgets/papers/back_box_with_actions.dart';
import 'package:tutoke_app/ui/components/buttons/solid_button.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

// TODO: add true location functionality
class EnableLocation extends StatefulWidget {
  const EnableLocation({super.key});

  @override
  State<EnableLocation> createState() => _EnableLocationState();
}

class _EnableLocationState extends State<EnableLocation> {
  String? _currentAddress;
  Position? _currentPosition;
  final LocationController _locationController = LocationController();

  @override
  void initState() {
    super.initState();
    _getCurrentLocation(context);
  }

  Future<void> _getCurrentLocation(BuildContext context) async {
    await _locationController.getCurrentLocation(context, (position, address) {
      _currentPosition = position;
      _currentAddress = address;
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return BackBoxWithActions(
      body: SafeArea(
        child: Scaffold(
          backgroundColor: kWhiteColor,
          body: Padding(
            padding: const EdgeInsets.only(bottom: 32, left: 18, right: 18),
            child: Column(
              children: [
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          'assets/svgs/location.svg',
                          semanticsLabel: 'Verify Location Permission SVG',
                          height: 100,
                        ),
                        const SizedBox(height: 24),
                        const Text(
                          'Enable Location',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'You need to enable location \n to be able to use the App',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: kSemiBlackColor,
                            fontSize: 16,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SolidButton(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 18),
                      onPressed: () async {
                        await _getCurrentLocation(context);
                        if (!context.mounted) return;
                        if (_currentPosition != null) {
                          debugPrintCustom(
                              '_currentPosition $_currentPosition');
                        }
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const NearbyPreference(
                              isRegistration: true,
                            ),
                          ),
                        );
                      },
                      text: 'Agree and Continue',
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
