import 'package:flutter/material.dart';
import 'package:tutoke_app/ui/screens/loading/loading_shimmer.dart';

class ShimmerImageCard extends StatelessWidget {
  const ShimmerImageCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Shimmer background using ShimmerBox
        ShimmerView(
          shimmerWidgets: [
            ShimmerBox(
              flex: 1,
              widthFactor: 1.0,
              padding: 0,
              color: Colors.grey[300]!,
              borderRadius: const BorderRadius.all(
                Radius.circular(16),
              ),
            ),
          ],
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
        ),
      ],
    );
  }
}

Widget buildLoadingShimmer() {
  return GridView.builder(
    clipBehavior: Clip.none,
    itemCount: 3, // Number of shimmer cards to display
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      childAspectRatio: 0.65,
      mainAxisSpacing: 8.0,
      crossAxisSpacing: 8.0,
    ),
    itemBuilder: (context, index) {
      return const ShimmerImageCard(); // Use the shimmer widget
    },
  );
}
