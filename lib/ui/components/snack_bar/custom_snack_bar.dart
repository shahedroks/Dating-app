import 'package:flutter/material.dart';
import 'package:tutoke_app/enums/snack_bar_type_enum.dart';

class CustomSnackBar {
  static SnackBar showSnackBar(BuildContext context, String message,
      SnackBarType type, VoidCallback action) {
    Color backgroundColor;
    Icon icon;

    switch (type) {
      case SnackBarType.info:
        backgroundColor = Colors.blue;
        icon = const Icon(Icons.info, color: Colors.white);
        break;
      case SnackBarType.success:
        backgroundColor = Colors.green;
        icon = const Icon(Icons.check_circle, color: Colors.white);
        break;
      case SnackBarType.warning:
        backgroundColor = Colors.orange;
        icon = const Icon(Icons.warning, color: Colors.white);
        break;
      case SnackBarType.error:
        backgroundColor = Colors.red;
        icon = const Icon(Icons.error, color: Colors.white);
        break;
      default:
        backgroundColor = Colors.black;
        icon = const Icon(Icons.message, color: Colors.white);
    }

    return SnackBar(
      backgroundColor: backgroundColor,
      content: Row(
        children: [
          icon,
          const SizedBox(width: 8),
          Expanded(
              child:
                  Text(message, style: const TextStyle(color: Colors.white))),
          TextButton(
            onPressed: action,
            child: const Text('Action', style: TextStyle(color: Colors.white)),
          ),
          IconButton(
            icon: const Icon(Icons.close, color: Colors.white),
            onPressed: () {
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
            },
          ),
        ],
      ),
    );
  }
}
