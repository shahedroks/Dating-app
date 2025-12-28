import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/services/location_service.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:tutoke_app/util/helpers/location_util.dart';

class LocationController {
  final LocationService _locationService = LocationService();
  final LocationUtil _locationUtil = LocationUtil();

  Future<void> getCurrentLocation(BuildContext context,
      Function(Position, String) onLocationObtained) async {
    bool hasPermission = await _locationService.handleLocationPermission();
    if (!context.mounted) return;
    if (!hasPermission) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
              'Location permissions are denied. Please edit your app settings'),
          action: SnackBarAction(
            backgroundColor: kPrimaryColor,
            textColor: kDarkBlackColor,
            label: 'Settings',
            onPressed: () {
              _locationService.openAppLocationSettings();
            },
          ),
        ),
      );
      return;
    }
    Position currentPosition = await _locationService.getCurrentPosition();
    String currentAddress =
        await _locationUtil.getAddressFromLatLng(currentPosition);
    if (!context.mounted) return;
    // Update UserProvider with the obtained location
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    userProvider.setUser(
      latitude: currentPosition.latitude,
      longitude: currentPosition.longitude,
    );
    onLocationObtained(currentPosition, currentAddress);
  }
}
