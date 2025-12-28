import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class Environment {
  static String get filename {
    if (kReleaseMode) {
      return '.env.production';
    }

    return '.env.development';
  }

  static String get apiUrl {
    return dotenv.env['API_URL'] ?? 'API_URL not found!';
  }

  static String get googleClientIdAndroid {
    return dotenv.env['GOOGLE_CLIENT_ID_ANDROID'] ??
        'GOOGLE_CLIENT_ID_ANDROID not found!';
  }

  static String get googleClientIdIos {
    return dotenv.env['GOOGLE_CLIENT_ID_IOS'] ??
        'GOOGLE_CLIENT_ID_IOS not found!';
  }

  static String get baseApiUrl {
    return dotenv.env['BASE_API_URL'] ?? 'BASE_API_URL not found!';
  }

  static String get chatBaseApiUrl {
    return dotenv.env['CHAT_BASE_API_URL'] ?? 'CHAT_BASE_API_URL not found!';
  }
}
