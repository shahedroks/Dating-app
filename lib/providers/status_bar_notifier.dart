import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class StatusBarNotifier extends ChangeNotifier {
  Color _statusBarColor = Colors.white;

  Color get statusBarColor => _statusBarColor;

  void setStatusBarColor(Color color) {
    _statusBarColor = color;
    // Determine the appropriate text color based on the background color
    final brightness = _statusBarColor.computeLuminance() > 0.5
        ? Brightness.dark
        : Brightness.light;

    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: _statusBarColor,
        statusBarIconBrightness: brightness,
      ),
    );
    notifyListeners();
  }
}
