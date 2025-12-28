import 'package:flutter/material.dart';

class OverlayScreen extends StatelessWidget {
  const OverlayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Show the overlay after the screen has loaded
      // ItsAMatchOverlay(context).show({});
    });

    return Scaffold(
      appBar: AppBar(title: Text('Overlay Screen')),
      body: Center(
        child: Text('Overlay is showing on top of this screen.'),
      ),
    );
  }
}
