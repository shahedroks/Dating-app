import 'package:flutter/material.dart';

class EmptyWidget extends StatelessWidget {
  final String title;
  final IconData? icon;

  const EmptyWidget({
    super.key,
    required this.title,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon ??
                Icons
                    .speaker_notes, // Use the provided icon or default to speaker_notes
            size: 50.0,
            color: Colors.black45,
          ),
          const SizedBox(height: 16.0),
          Text(
            title,
            style: const TextStyle(
              color: Colors.black45,
              fontSize: 18.0,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
