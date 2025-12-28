import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

// ============ ShimmerBox Widget ============
// Properties
//     flex (required): Specifies the flex factor of the Flexible widget that wraps the ShimmerBox.
//     widthFactor (required): Specifies how much of the available width the box should take up (fractional width).
//     padding: Sets the padding inside the container (default is 10.0).
//     color: Specifies the background color of the box (default is Colors.black87).
//     borderRadius: Sets the border radius for rounded corners (default is 15.0 circular radius).

// Usage Examples
// ShimmerBox(
//   flex: 1,
//   widthFactor: 0.8, // Takes 80% of the available width
//   padding: 8.0,
//   color: Colors.grey[300]!, // Light grey background
//   borderRadius: BorderRadius.circular(12.0),
// )

// ============ ShimmerView  Widget ============
// Properties:
//     shimmerWidgets (required): A list of widgets to which the shimmering effect will be applied.
//     baseColor: The base color of the shimmer animation (default is Colors.black38).
//     highlightColor: The highlight color of the shimmer animation (default is Colors.black45).

// Usage Examples
// ShimmerView(
//   shimmerWidgets: [
//     ShimmerBox(flex: 1, widthFactor: 0.9),
//     ShimmerBox(flex: 1, widthFactor: 0.7),
//     ShimmerBox(flex: 1, widthFactor: 0.5),
//   ],
//   baseColor: Colors.grey[300]!,  // Light grey base color
//   highlightColor: Colors.grey[100]!, // Lighter grey highlight color
// )

// ============ LoadingShimmer Widget ============
// PropertiesProperties:
//     shimmerWidgets (required): A list of widgets to be used as shimmer placeholders.

// Usage Examples
// LoadingShimmer(
//   shimmerWidgets: [
//     ShimmerBox(flex: 1, widthFactor: 0.9),
//     ShimmerBox(flex: 1, widthFactor: 0.8),
//     ShimmerBox(flex: 1, widthFactor: 0.6),
//   ],
// )

class ShimmerBox extends StatelessWidget {
  final int flex;
  final double widthFactor;
  final double padding;
  final Color color;
  final BorderRadius borderRadius;

  const ShimmerBox({
    super.key,
    required this.flex,
    required this.widthFactor,
    this.padding = 10.0,
    this.color = Colors.black87,
    this.borderRadius = const BorderRadius.all(Radius.circular(15.0)),
  });

  @override
  Widget build(BuildContext context) {
    return Flexible(
      flex: flex,
      child: FractionallySizedBox(
        widthFactor: widthFactor,
        child: Container(
          padding: EdgeInsets.all(padding),
          decoration: BoxDecoration(
            color: color,
            borderRadius: borderRadius,
          ),
        ),
      ),
    );
  }
}

class ShimmerView extends StatelessWidget {
  final List<Widget> shimmerWidgets;
  final Color baseColor;
  final Color highlightColor;

  const ShimmerView({
    super.key,
    required this.shimmerWidgets,
    this.baseColor = Colors.black38,
    this.highlightColor = Colors.black45,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: baseColor,
      highlightColor: highlightColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: shimmerWidgets,
      ),
    );
  }
}

class LoadingShimmer extends StatelessWidget {
  final List<Widget> shimmerWidgets;

  const LoadingShimmer({
    super.key,
    required this.shimmerWidgets,
  });

  @override
  Widget build(BuildContext context) {
    return ShimmerView(
      shimmerWidgets: shimmerWidgets,
    );
  }
}
