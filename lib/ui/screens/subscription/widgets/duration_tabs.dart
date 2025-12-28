import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/providers/subscription_choices_model_provider.dart';
import 'package:tutoke_app/util/constants/colors.dart';

class DurationTabsWidget extends StatelessWidget {
  const DurationTabsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final subscription = context.watch<SubscriptionChoicesModel>();

    // Determine the initial index based on the selected duration
    final int initialIndex = subscription.selectedDuration == '7 days' ? 0 : 1;

    return Container(
      padding: const EdgeInsets.all(4.0),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F3F4),
        borderRadius: BorderRadius.circular(28.0),
      ),
      child: DefaultTabController(
        initialIndex: initialIndex,
        length: 2,
        child: TabBar(
          onTap: (index) {
            String selectedDuration = index == 0 ? '7 days' : '14 days';
            subscription.setDuration(selectedDuration);
          },
          dividerColor: Colors.transparent,
          indicatorSize: TabBarIndicatorSize.tab,
          indicator: BoxDecoration(
            color: kPrimaryBlackColor,
            borderRadius: BorderRadius.circular(24.0),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                offset: const Offset(0, 4),
                blurRadius: 4,
              ),
            ],
          ),
          unselectedLabelStyle: const TextStyle(
            color: Color(0xFF6E7887),
          ),
          labelStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          splashBorderRadius: BorderRadius.circular(24.0),
          tabs: const [
            Tab(
              child: Text(
                '7 days',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Tab(
              child: Text(
                '14 days',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
