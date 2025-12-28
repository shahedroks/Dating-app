import 'dart:math';
import 'package:flutter/material.dart';
import 'package:tutoke_app/main.dart';

class ItsAMatchWiggleOverlay {
  final BuildContext context;
  final VoidCallback? onDismissed;
  OverlayEntry? _overlayEntry;

  ItsAMatchWiggleOverlay(this.context, {this.onDismissed});

  // Method to show the overlay with a message
  void show(String message) {
    if (_overlayEntry != null) return;

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned.fill(
        child: Material(
          color: Colors.transparent,
          child: _ItsAMatchWiggleOverlayContent(onDismiss: _hideOverlay),
        ),
      ),
    );

    // Access the overlay using the navigatorKey
    OverlayState? overlayState = navigatorKey.currentState?.overlay;
    if (overlayState != null) {
      overlayState.insert(_overlayEntry!);
    }
  }

  // Method to hide the overlay and call onDismissed callback
  void _hideOverlay() {
    if (_overlayEntry != null) {
      _overlayEntry?.remove();
      _overlayEntry = null;
      onDismissed?.call();
    }
  }
}

class _ItsAMatchWiggleOverlayContent extends StatefulWidget {
  final VoidCallback? onDismiss;

  const _ItsAMatchWiggleOverlayContent({this.onDismiss});

  @override
  _ItsAMatchWiggleOverlayContentState createState() =>
      _ItsAMatchWiggleOverlayContentState();
}

class _ItsAMatchWiggleOverlayContentState
    extends State<_ItsAMatchWiggleOverlayContent>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotationAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _translationAnimation;

  @override
  void initState() {
    super.initState();

    // Initialize the AnimationController for continuous animation
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    // Define animations for rotation, scaling, and translation
    _rotationAnimation = Tween<double>(begin: 0, end: -pi / 36).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.8).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _translationAnimation = Tween<double>(begin: 0, end: -50).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final images = [
      'assets/images/lopez.jpg',
      'assets/images/herieth.jpg',
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: GestureDetector(
          onTap: () {
            // Trigger the animation on tap
          },
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: images.asMap().entries.map((entry) {
                  int index = entry.key;
                  String image = entry.value;

                  // Apply staggered effect for each image
                  final double stagger =
                      index * -0.25; // Staggering delay for each image
                  final double rotation = _rotationAnimation.value - stagger;

                  return Transform.rotate(
                    angle: rotation,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        image,
                        width: 120,
                        height: 150,
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ),
      ),
    );
  }
}
