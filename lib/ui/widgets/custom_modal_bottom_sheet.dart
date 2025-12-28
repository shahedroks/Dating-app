import 'package:flutter/material.dart';

void showCustomModalBottomSheet(BuildContext context, Widget child) {
  showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    backgroundColor: Colors.white,
    barrierColor: Colors.black54,
    isScrollControlled: true,
    builder: (BuildContext context) {
      return SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(16.0),
            ),
            // Apply a surface tint-like effect
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                spreadRadius: 2,
                blurRadius: 8,
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.only(
              top: 32.0,
              left: 20.0,
              right: 20.0,
              bottom: 28.0,
            ),
            child: child,
          ),
        ),
      );
    },
  );
}
