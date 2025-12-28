import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ShimmerAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(56.0);

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Align(
        alignment: Alignment.centerLeft,
        child: Container(
          height: 24.0,
          width: 100.0,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(4.0)),
            color: Colors.grey[300],
          ),
          margin: const EdgeInsets.symmetric(vertical: 10.0),
        ),
      ),
    );
  }
}

class ShimmerMatchesLoading extends StatelessWidget {
  const ShimmerMatchesLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 65.0,
      alignment: Alignment.centerLeft,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        shrinkWrap: true,
        itemCount: 5, // Simulating 5 loading avatars
        itemBuilder: (BuildContext context, int index) {
          return Padding(
            padding: const EdgeInsets.only(right: 10.0),
            child: Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: Colors.grey[100]!,
              child: CircleAvatar(
                radius: 30.0,
                backgroundColor: Colors.grey[300],
              ),
            ),
          );
        },
      ),
    );
  }
}

class ShimmerConversationListLoading extends StatelessWidget {
  const ShimmerConversationListLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SizedBox(
        height: 120,
        child: ListView.builder(
          clipBehavior: Clip.antiAlias,
          itemCount: 5, // Simulating 5 conversation rows
          itemBuilder: (BuildContext context, int index) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 25.0,
                      backgroundColor: Colors.grey[300],
                    ),
                    const SizedBox(width: 15.0),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: 150.0,
                          height: 20.0,
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.all(
                              Radius.circular(4),
                            ),
                            color: Colors.grey[300],
                          ),
                        ),
                        const SizedBox(height: 4.0),
                        Container(
                          width: 100.0,
                          height: 15.0,
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.all(
                              Radius.circular(4),
                            ),
                            color: Colors.grey[300],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
