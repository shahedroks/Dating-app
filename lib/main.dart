import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/controllers/match_controller.dart';
import 'package:tutoke_app/controllers/profile_controller.dart';
import 'package:tutoke_app/controllers/swipe_match_controller.dart';
import 'package:tutoke_app/enums/app_state_enum.dart';
import 'package:tutoke_app/models/environment_model.dart';
import 'package:tutoke_app/providers/subscription_choices_model_provider.dart';
import 'package:tutoke_app/models/user_data_model.dart';
import 'package:tutoke_app/providers/subscription_features_provider.dart';
import 'package:tutoke_app/providers/swipe_data_provider.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/services/live_chat_service.dart';
import 'package:tutoke_app/ui/screens/authentication/screens/login.dart';
import 'package:tutoke_app/ui/screens/authentication/screens/splash.dart';
import 'package:tutoke_app/ui/screens/discovery/screens/user_main.dart';
import 'package:tutoke_app/providers/subscription_tab_controller_provider.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  // TODO: Check if debug mode is on before allowing the app to run while it is
  // in production
  // Load .env file
  await dotenv.load(fileName: Environment.filename);

  // Restrict orientation to PORTRAIT mode only
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));

  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context) => UserProvider()),
      ChangeNotifierProvider(create: (context) => SubscriptionProvider()),
      ChangeNotifierProvider(create: (_) => SubscriptionChoicesModel()),
      ChangeNotifierProvider(
          create: (_) => SubscriptionTabControllerProvider()),
      ChangeNotifierProvider(create: (context) => SwipeDataProvider()),
      ChangeNotifierProvider(
        create: (context) => SwipeMatchController(context: context),
      ),
    ],
    child: const App(),
  ));
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SubscriptionProvider>(
      builder: (context, subscriptionProvider, child) {
        final currentTheme = subscriptionProvider.currentTheme;
        final level = subscriptionProvider.currentLevel;
        debugPrintCustom('User subscription level $level');

        return MaterialApp(
          navigatorKey: navigatorKey,
          debugShowCheckedModeBanner: false,
          title: 'Tutoke App',
          themeMode: ThemeMode.light,
          theme: currentTheme,
          darkTheme: ThemeData(),
          home: FutureBuilder<AppState>(
            future: _initializeApp(context),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Splash();
              } else if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              } else {
                final appState = snapshot.data;
                if (appState == AppState.loggedIn) {
                  return const UserMain();
                } else {
                  return const Login();
                }
              }
            },
          ),
        );
      },
    );
  }

  Future<AppState> _initializeApp(BuildContext context) async {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    // TODO: Load subscription level from user data
    // final subscriptionProvider =
    //     Provider.of<SubscriptionProvider>(context, listen: false);
    final accessToken = await userProvider.loadAccessToken();

    // Fetch profile using ProfileController
    if (accessToken != null) {
      if (!context.mounted) return AppState.loggedOut;
      LiveChatSocketService().initSocket(context);
      await ProfileController(userProvider).fetchMyProfile(context);
      // subscriptionProvider.updateSubscription(SubscriptionLevel.premium);
      MatchController.loadMatches(context).then((matches) {
        List<UserDataModel> rooms =
            matches.map((match) => match.userData).toList();
        LiveChatSocketService().joinUserRooms(rooms);
        LiveChatSocketService().listenUserForMessages(rooms);
      });
      return AppState.loggedIn;
    } else {
      return AppState.loggedOut;
    }
  }
}
