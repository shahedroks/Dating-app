import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tutoke_app/ui/screens/discovery/screens/user_home.dart';
import 'package:tutoke_app/ui/screens/discovery/screens/user_liked_by.dart';
import 'package:tutoke_app/ui/screens/discovery/screens/user_messages.dart';
import 'package:tutoke_app/ui/components/bottom_nav/molten_navigation_bar.dart';
import 'package:tutoke_app/util/constants/colors.dart';

class UserMain extends StatefulWidget {
  const UserMain({super.key});

  @override
  State<UserMain> createState() => _UserMainState();
}

class _UserMainState extends State<UserMain> {
  // a variable to store the current selected tab. can be used to control PageView
  int _selectedIndex = 1;

  @override
  Widget build(BuildContext context) {
    // TODO: CHECK NETWORK CONNECTIVITY AND PUT LOADING STATE IF NETWORK IS NOT AVAILABLE
    return Scaffold(
        bottomNavigationBar: MoltenBottomNavigationBar(
          margin: const EdgeInsets.only(
            bottom: 32.0,
            left: 56.0,
            right: 56.0,
            top: 16.0,
          ),
          borderRadius: BorderRadius.circular(22.0),
          domeWidth: 65.0,
          domeHeight: 4.0,
          domeCircleSize: 50.0,
          barHeight: 80.0,
          barColor: kPrimaryBlackColor,
          domeCircleColor: kPrimaryBlackColor,
          selectedIndex: _selectedIndex,
          tabs: [
            MoltenTab(
              icon: SvgPicture.asset(
                'assets/svgs/star-home.svg',
                fit: BoxFit.none,
              ),
              selectedIcon: SvgPicture.asset(
                'assets/svgs/star-home-filled.svg',
                fit: BoxFit.none,
              ),
              // selectedColor: Colors.yellow,
            ),
            MoltenTab(
              icon: SvgPicture.asset(
                'assets/svgs/flip.svg',
                fit: BoxFit.none,
              ),
              selectedIcon: SvgPicture.asset(
                'assets/svgs/flip-filled.svg',
                fit: BoxFit.none,
              ),
              // selectedColor: Colors.yellow,
            ),
            MoltenTab(
              icon: SvgPicture.asset(
                'assets/svgs/message.svg',
                fit: BoxFit.none,
              ),
              selectedIcon: SvgPicture.asset(
                'assets/svgs/message-filled.svg',
                fit: BoxFit.none,
              ),
              // selectedColor: Colors.yellow,
            ),
          ],
          onTabChange: (clickedIndex) {
            setState(() {
              _selectedIndex = clickedIndex;
            });
          },
        ),
        body: SafeArea(
          child: SizedBox(
            // decoration:
            //     BoxDecoration(border: Border.all(width: 1, color: Colors.black)),
            child: Padding(
              padding: const EdgeInsets.only(
                right: 24.0,
                left: 24.0,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    child: _getSelectedWidget(_selectedIndex),
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}

Widget _getSelectedWidget(int index) {
  switch (index) {
    case 0:
      return const Expanded(child: Center(child: UserLikedBy()));
    case 1:
      return const Expanded(child: Center(child: UserHome()));
    case 2:
      return const Expanded(child: Center(child: UserMessages()));
    default:
      return const Expanded(child: UserHome());
  }
}
