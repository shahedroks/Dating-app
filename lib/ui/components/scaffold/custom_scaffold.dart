import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomScaffold extends StatelessWidget {
  final String appBarTitle;
  final Color backgroundColor;
  final Widget body;

  const CustomScaffold({
    super.key,
    required this.appBarTitle,
    required this.backgroundColor,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    // Update the status bar color to match the scaffold's background color
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: backgroundColor,
      statusBarIconBrightness: backgroundColor.computeLuminance() > 0.5
          ? Brightness.dark
          : Brightness
              .light, // Change icon brightness based on background color
    ));

    return Scaffold(
      appBar: AppBar(
        title: Text(appBarTitle),
        backgroundColor: backgroundColor,
      ),
      backgroundColor: backgroundColor,
      body: body,
    );
  }
}
