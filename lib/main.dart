import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/controllers/swipe_match_controller.dart';
import 'package:tutoke_app/providers/subscription_choices_model_provider.dart';
import 'package:tutoke_app/providers/subscription_features_provider.dart';
import 'package:tutoke_app/providers/swipe_data_provider.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/ui/screens/authentication/screens/splash.dart';
import 'package:tutoke_app/ui/screens/discovery/screens/user_main.dart';
import 'package:tutoke_app/providers/subscription_tab_controller_provider.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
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
          home: const Splash(),
        );
      },
    );
  }
}
