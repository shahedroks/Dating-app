// Stub Environment Model - No environment variables needed for UI-only mode
class Environment {
  static String get filename {
    return '.env.development';
  }

  static String get apiUrl {
    return ''; // Not used in UI-only mode
  }

  static String get googleClientIdAndroid {
    return ''; // Not used in UI-only mode
  }

  static String get googleClientIdIos {
    return ''; // Not used in UI-only mode
  }

  static String get baseApiUrl {
    return ''; // Not used in UI-only mode
  }

  static String get chatBaseApiUrl {
    return ''; // Not used in UI-only mode
  }
}
