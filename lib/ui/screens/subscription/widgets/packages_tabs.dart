import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/enums/subscription_level_enum.dart';
import 'package:tutoke_app/providers/subscription_choices_model_provider.dart';
import 'package:tutoke_app/ui/components/custom-checkbox.dart';
import 'package:tutoke_app/ui/components/tag.dart';
import 'package:tutoke_app/providers/subscription_tab_controller_provider.dart';
import 'package:tutoke_app/util/constants/colors.dart';

class PackageTabWidget extends StatefulWidget {
  const PackageTabWidget({super.key});

  @override
  State<PackageTabWidget> createState() => _PackageTabWidgetState();
}

class _PackageTabWidgetState extends State<PackageTabWidget>
    with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    final subscription = context.watch<SubscriptionChoicesModel>();
    final tabProvider = context.watch<SubscriptionTabControllerProvider>()
      ..initializeController(this, subscription);

    return DefaultTabController(
      length: tabProvider.tabPackages.length,
      child: Expanded(
        child: Column(
          children: [
            TabBar(
              controller: tabProvider.tabController,
              indicatorColor: Colors.transparent,
              dividerColor: Colors.transparent,
              splashFactory: NoSplash.splashFactory,
              unselectedLabelStyle: const TextStyle(
                color: kLightBlackColor,
              ),
              labelStyle: const TextStyle(
                fontWeight: FontWeight.bold,
                color: kPrimaryBlackColor,
              ),
              labelPadding: EdgeInsets.zero,
              tabs: List.generate(
                tabProvider.tabPackages.length,
                (index) => _tabWidget(tabProvider.tabPackages[index].label,
                    index, tabProvider.tabPackages.length),
              ),
              onTap: (index) {
                SubscriptionLevel category = tabProvider.tabPackages[index];
                subscription.setCategory(category);
              },
            ),
            const Gap(24),
            Expanded(
              child: TabBarView(
                controller: tabProvider.tabController,
                children: [
                  _buildSoloTabContent(),
                  _buildPremiumTabContent(subscription.isPremiumSelected),
                  _buildGhostTabContent(subscription.isGhostSelected),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tabWidget(String text, int index, int totalTabs) {
    return Container(
      height: 32,
      width: double.infinity,
      decoration: BoxDecoration(
          border: (index == totalTabs - 1)
              ? null
              : const Border(
                  right: BorderSide(
                      color: Color(0xFF454545),
                      width: 1,
                      style: BorderStyle.solid),
                )),
      child: Tab(
        child: Text(
          text,
          style: const TextStyle(
            overflow: TextOverflow.ellipsis,
            fontWeight: FontWeight.w600,
            fontFamily: 'Inter',
          ),
        ),
      ),
    );
  }

  // Unique content for each tab view
  Widget _buildSoloTabContent() {
    final subscription = context.watch<SubscriptionChoicesModel>();
    final tabProvider = context.watch<SubscriptionTabControllerProvider>();

    final likedByKey = GlobalKey();
    tabProvider.registerNamedKey("likedBy", likedByKey);

    return SingleChildScrollView(
      controller: tabProvider.scrollController,
      child: Column(
        children: [
          _buildFeatureCard(
            title: 'Swipes',
            label: '500+ swipes',
            price:
                'Tsh. ${subscription.getSingleItemAdjustedPrice('500+ swipes').toStringAsFixed(0)}',
            description:
                'Lorem ipsum dolor sit amet consectetur. Pellentesque sollicitudin adipiscing arcu sapien in aliquet sed dignissim morbi.',
            bgColor: kSwipesPricingColor,
            textColor: kSwipesTextColor,
            tagIcon: 'assets/svgs/flip-filled.svg',
            tagIconColor: kSwipesTextColor,
            tagLabelColor: kSwipesTextColor,
            isSelected:
                subscription.selectedSingleItems['500+ swipes'] ?? false,
            onSelected: () => subscription.toggleSingleItem('500+ swipes'),
          ),
          _buildFeatureCard(
            key: likedByKey,
            title: 'Admirer',
            label: 'Reveal Secret Admirers',
            price:
                'Tsh. ${subscription.getSingleItemAdjustedPrice('See who likes you').toStringAsFixed(0)}',
            description:
                'Lorem ipsum dolor sit amet consectetur. Pellentesque sollicitudin adipiscing arcu sapien in aliquet sed dignissim morbi.',
            bgColor: kLikesByPricingColor,
            tagIcon: 'assets/svgs/star-filled.svg',
            tagIconColor: kLikesByPricingColor,
            tagIconHeight: 16,
            checkSelectedBgColor: kLikesByTextColor,
            isSelected:
                subscription.selectedSingleItems['See who likes you'] ?? false,
            onSelected: () =>
                subscription.toggleSingleItem('See who likes you'),
          ),
          _buildFeatureCard(
            title: 'Filters',
            label: 'Unlock all filters',
            price:
                'Tsh. ${subscription.getSingleItemAdjustedPrice('Filters').toStringAsFixed(0)}',
            description:
                'Lorem ipsum dolor sit amet consectetur. Pellentesque sollicitudin adipiscing.',
            bgColor: kFiltersPricingColor,
            textColor: kFiltersTextColor,
            tagIcon: 'assets/svgs/filter-pricing.svg',
            tagIconColor: kFiltersPricingColor,
            isSelected: subscription.selectedSingleItems['Filters'] ?? false,
            onSelected: () => subscription.toggleSingleItem('Filters'),
          ),
          const Gap(70),
        ],
      ),
    );
  }

  Widget _buildPremiumTabContent(bool isSelected) {
    final subscription = context.watch<SubscriptionChoicesModel>();

    return SingleChildScrollView(
      child: _buildFullPackageCard(
        tag: 'premium_package',
        title: 'Premium',
        price:
            'Tsh. ${subscription.getFullPackagesAdjustedPrice(SubscriptionLevel.premium).toStringAsFixed(0)}',
        bgColor: kPremiumPricingColor,
        tagIcon: 'assets/svgs/premium.svg',
        tagLabel: 'Most Popular',
        tagIconColor: kPrimaryBlackColor,
        tagIconHeight: 16,
        textColor: kPrimaryBlackColor,
        isSelected: isSelected,
        checkSelectedBgColor: kPrimaryBlackColor,
        onSelected: () => subscription.togglePackage(SubscriptionLevel.premium),
        features: [
          'Filter by religion, interests, ethnicity, age or distance',
          'Unlimited swipes',
          'See who likes you and get to choose',
          'Unsend messages, get to see sent receipts',
          'More filters, choose to see either premium or free users or both',
        ],
      ),
    );
  }

  Widget _buildGhostTabContent(bool isSelected) {
    final subscription = context.watch<SubscriptionChoicesModel>();

    return SingleChildScrollView(
      child: _buildFullPackageCard(
        tag: 'ghost_package',
        title: 'Ghost Mode',
        price:
            'Tsh. ${subscription.getFullPackagesAdjustedPrice(SubscriptionLevel.ghost).toStringAsFixed(0)}',
        features: [
          'Filter by religion, interests, ethnicity, age or distance',
          'Unlimited swipes',
          'See who likes you and get to choose',
          'Unsend messages, get to see sent receipts',
          'More filters, choose to see either premium or free users or both',
          'Do not appear in swipes',
          'Can send messages to any user. Max of two messages to any user initially',
        ],
        bgColor: kGhostPricingColor,
        tagIcon: 'assets/svgs/ghost.svg',
        tagLabel: 'Be Invisible',
        tagIconHeight: 16,
        isSelected: isSelected,
        onSelected: () => subscription.togglePackage(SubscriptionLevel.ghost),
      ),
    );
  }

  Widget _buildFeatureCard({
    required String title,
    required String label,
    required String price,
    required String description,
    required Color bgColor,
    required VoidCallback onSelected,
    required bool isSelected,
    Color? tagIconColor,
    double? tagIconHeight,
    Color? textColor,
    Color? tagFillColor,
    Color? tagLabelColor,
    String? tagIcon,
    Color? checkSelectedBgColor,
    Key? key,
  }) {
    return GestureDetector(
      key: key,
      onTap: onSelected,
      child: Container(
        padding: const EdgeInsets.all(20),
        margin: const EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: kPrimaryBlackColor.withOpacity(0.2),
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Tag(
                  tagLabel: title,
                  tagIcon: tagIcon,
                  tagIconColor: tagIconColor,
                  tagIconHeight: tagIconHeight,
                  tagFillColor: tagFillColor,
                  tagLabelColor: tagLabelColor ?? bgColor,
                ),
                CustomCheckbox(
                  isSelected: isSelected,
                  onSelected: onSelected,
                  checkColor: bgColor,
                  checkSelectedBgColor: textColor ?? checkSelectedBgColor,
                ),
              ],
            ),
            const Gap(16),
            Text(
              label,
              style: TextStyle(
                color: textColor ?? Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 24,
                fontFamily: 'Inter',
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const Gap(8),
            Text(
              price,
              style: TextStyle(
                color: textColor ?? Colors.white,
                fontWeight: FontWeight.bold,
                fontFamily: 'Inter',
                fontSize: 20,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const Gap(12),
            Text(
              description,
              style: TextStyle(
                color: textColor ?? Colors.white,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFullPackageCard({
    required String tag,
    required String title,
    required String price,
    required List<String> features,
    required Color bgColor,
    required String tagLabel,
    Color? tagIconColor,
    double? tagIconHeight,
    Color? tagFillColor,
    Color? tagLabelColor,
    Color? textColor,
    String? tagIcon,
    Color? checkSelectedBgColor,
    required VoidCallback onSelected,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: onSelected,
      child: Container(
        padding: const EdgeInsets.all(20),
        margin: const EdgeInsets.only(bottom: 70),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: kPrimaryBlackColor.withOpacity(0.2),
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // "Most popular" badge at the top
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Tag(
                  tagLabel: tagLabel,
                  tagIcon: tagIcon,
                  tagLabelColor: tagLabelColor,
                  tagIconHeight: tagIconHeight,
                  tagFillColor: tagFillColor,
                  tagIconColor: tagIconColor,
                ),
                CustomCheckbox(
                  isSelected: isSelected,
                  onSelected: onSelected,
                  checkColor: bgColor,
                  checkSelectedBgColor: checkSelectedBgColor,
                ),
              ],
            ),
            const Gap(16),
            Text(
              title,
              style: TextStyle(
                color: textColor ?? Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w800,
                fontFamily: 'Inter',
              ),
            ),
            const Gap(16),

            Text(
              price,
              style: TextStyle(
                color: textColor ?? Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Gap(16),
            // Features list
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: features.map((feature) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.check,
                      color: textColor ?? Colors.white,
                      size: 18,
                    ),
                    const Gap(8),
                    Expanded(
                      child: Text(
                        feature,
                        style: TextStyle(
                          color: textColor ?? Colors.white,
                          height: 2,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
