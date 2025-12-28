import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/ui/components/avatar/user_avatar.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:pulsator/pulsator.dart';

class Find extends StatefulWidget {
  const Find({super.key});

  @override
  State<Find> createState() => _FindState();
}

class _FindState extends State<Find> {
  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final image = userProvider.serverImages?[0] ?? '';
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  width: 430,
                  height: 430,
                  child: Pulsator(
                    autoStart: true,
                    style: const PulseStyle(color: kSecondaryColor),
                    count: 5,
                    duration: const Duration(seconds: 3),
                    repeat: 0,
                    child: CircleAvatar(
                      radius: 53,
                      backgroundColor: kLightGreyColor,
                      child: UserAvatar(
                        radius: 50,
                        imagePath: image,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 0),

                // Finding people text
                const Text(
                  'Finding people near you...',
                  style: TextStyle(
                    color: kLightBlackColor,
                    fontSize: 16,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ]),
        ),
      ),
    );
  }
}
