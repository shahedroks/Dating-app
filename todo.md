Fetching User Profile

When to Fetch User Profile from the Server:

    On User Login: When the user logs in, fetch the profile to ensure the app has the most up-to-date information.
    On App Launch: If the user is already logged in, fetch the profile when the app is launched or comes into focus to refresh data.
    On Specific Actions: When the user navigates to their profile page or performs actions that require the latest profile information (e.g., updating profile settings).

Frequency of Fetching:

    Not Too Frequently: Avoid fetching the profile too often to reduce server load and improve app performance. Implement caching mechanisms to balance between having fresh data and not overloading the server.
    Conditional Fetching: Check if the data in the secure storage is still valid and fresh. If not, fetch from the server.

Maintaining Persistence Across Sessions

Steps to Maintain Persistence:

    Store User Data in Secure Storage: When the user logs in or the profile is fetched from the server, store the data in secure storage. This ensures the data persists even if the app is closed or the device is restarted.

    Update In-Memory Data: Update the in-memory state (variables in your provider) whenever the profile data is fetched from the server or changed.

    Read from Secure Storage on App Launch: When the app launches, read the user data from secure storage to populate the in-memory state. This ensures the app starts with the last known user data without needing an immediate server call.

    Sync In-Memory Data with Secure Storage: After fetching data from the server or updating the profile, write the changes to secure storage to keep it in sync.

Implementation Flow:

    On Login:
        Fetch user profile from the server.
        Update in-memory state using setUserProfile.
        Store the data in secure storage using setUser.

    On App Launch:
        Read user data from secure storage using _loadUserData.
        Populate in-memory state with the retrieved data.

    On Profile Fetch/Update:
        Fetch profile data from the server.
        Update in-memory state using setUserProfile.
        Sync the updated data to secure storage using setUser.

Summary

    Fetch Profile from Server: On login, app launch (if necessary), and specific actions.
    Store Data in Secure Storage: Ensure data persists across sessions by storing it whenever it changes.
    Read Data on App Launch: Load data from secure storage on app launch to initialize the in-memory state.
    Sync Data: Keep in-memory state and secure storage synchronized to maintain data consistency.



    
import 'package:flutter/material.dart';
import 'package:tutoke_app/services/api_service.dart';
import 'package:tutoke_app/util/debug_utils.dart';

class ProfileController {
  Future fetchMyProfile(BuildContext context) async {
    final profileResponse = await ApiService.fetchCurrentUserData(context);
    debugPrintCustom(profileResponse.toString());
    return profileResponse;
  }
}


if i want to fetch on app launch how do i do that given that myApp is shown below?
also how do i check if user is logged in before attempting to fetch
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/models/environment.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/ui/screens/user_home/widgets/user_main.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:tutoke_app/util/theme/light_theme.dart';
import 'package:tutoke_app/providers/status_bar_notifier.dart';

Future<void> main() async {
  // Load .env file
  await dotenv.load(fileName: Environment.filename);

  // Restrict orientation to PORTRAIT mode only
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context) => StatusBarNotifier()),
      ChangeNotifierProvider(create: (context) => UserProvider()),
    ],
    child: const App(),
  ));
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    // Initial status bar setup to ensure scaffold background matches the status bar
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<StatusBarNotifier>(context, listen: false)
          .setStatusBarColor(kPrimaryColor);
    });

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tutoke App',
      themeMode: ThemeMode.light,
      theme: lightTheme,
      darkTheme: ThemeData(), //TODO: fix before deployment
      home:
          const UserMain(), //TODO: Splash consistent for every user, signup for first time user, login for existing user and user home for logged in user
    );
  }
}

