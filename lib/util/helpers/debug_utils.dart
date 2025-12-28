import 'package:flutter/foundation.dart';

void debugPrintCustom(String message) {
  if (kDebugMode) {
    print('🚀 ~ $message');
  }
}
