import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/providers/subscription_choices_model_provider.dart';
import 'package:tutoke_app/ui/components/buttons/solid_button.dart';
import 'package:tutoke_app/ui/screens/subscription/widgets/duration_tabs.dart';
import 'package:tutoke_app/ui/screens/subscription/widgets/packages_tabs.dart';
import 'package:tutoke_app/ui/widgets/papers/back_box_with_title_center.dart';
import 'package:tutoke_app/util/constants/colors.dart';

class SubscriptionView extends StatefulWidget {
  final VoidCallback? onInit;
  const SubscriptionView({super.key, this.onInit});

  @override
  State<SubscriptionView> createState() => _SubscriptionViewState();
}

class _SubscriptionViewState extends State<SubscriptionView>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onInit?.call();
    });
  }

  @override
  Widget build(BuildContext context) {
    return BackBoxWithTitle(
      title: const Text(
        'Select your plan',
        style: TextStyle(
          color: kPrimaryBlackColor,
          fontSize: 21,
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w600,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 20.0, right: 20.0),
        child: Stack(
          children: [
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ======= Description ========
                        Text(
                          'We believe in flexibility and affordability, which is why we\'ve designed a range of pricing plans for our single feature as well as full packages.',
                          style: TextStyle(
                            color: kLightBlackColor,
                            fontSize: 16,
                            fontFamily: 'Inter',
                          ),
                        ),
                        Gap(24.0),

                        // ======= Body ========
                        Expanded(
                            child: Center(
                          child: Column(
                            children: [
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 42.0),
                                child: DurationTabsWidget(),
                              ),
                              Gap(12.0),
                              Text(
                                'No discount, billed one time only.',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: kLightBlackColor,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                              Gap(32.0),
                              PackageTabWidget(),
                            ],
                          ),
                        )),
                      ]),
                )
              ],
            ),
            Positioned(
              bottom: 8,
              left: 20,
              right: 20,
              child: Consumer<SubscriptionChoicesModel>(
                builder: (context, subscription, child) {
                  return SolidButton(
                    bgColor: kPrimaryBlackColor,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 18),
                    text: subscription.price == 0.0
                        ? 'Select Package'
                        : 'Pay Tsh. ${subscription.price.toInt()}',
                    onPressed: subscription.price == 0.0
                        ? () {} // Provide an empty function/snackbar if no package is selected
                        : () {
                            // Handle payment action
                          },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
