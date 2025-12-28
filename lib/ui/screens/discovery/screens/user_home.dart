import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:tutoke_app/ui/screens/discovery/widgets/user_home_widgets/swiper/swiper_main.dart';
import 'package:tutoke_app/ui/screens/discovery/widgets/user_home_widgets/user_home_nav.dart';

class UserHome extends StatefulWidget {
  const UserHome({super.key});

  @override
  State<UserHome> createState() => _UserHomeState();
}

class _UserHomeState extends State<UserHome> {
  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Padding(
          padding: EdgeInsets.only(top: 12.0),
          child: UserHomeNav(),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              top: 24.0,
            ),
            child: SwiperMain(),
          ),
        )
      ],
    );
  }
}
