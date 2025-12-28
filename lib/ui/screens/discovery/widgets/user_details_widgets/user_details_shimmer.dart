import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:tutoke_app/ui/screens/loading/loading_shimmer.dart';

class UserDetailShimmerWidget extends StatelessWidget {
  const UserDetailShimmerWidget({super.key});

  Widget _buildShimmerBox(double widthFactor, {int flex = 0}) {
    return ShimmerBox(
      flex: flex,
      widthFactor: widthFactor,
      color: Colors.black26,
      borderRadius: const BorderRadius.all(
        Radius.circular(10.0),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildShimmerBox(1),
        const Gap(10.0),
        _buildShimmerBox(0.5),
      ],
    );
  }
}
