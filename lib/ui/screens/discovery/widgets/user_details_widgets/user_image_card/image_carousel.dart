import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:tutoke_app/ui/screens/loading/loading_shimmer.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

class ImageCarousel extends StatefulWidget {
  final List<String> imagePaths;
  final ValueNotifier<int> pageNotifier;
  final int width, height;

  const ImageCarousel({
    super.key,
    required this.imagePaths,
    required this.pageNotifier,
    this.height = 1548,
    this.width = 1027,
  });

  @override
  State<ImageCarousel> createState() => _ImageCarouselState();
}

class _ImageCarouselState extends State<ImageCarousel> {
  final CarouselSliderController _controller = CarouselSliderController();
  bool isLoading = true;
  int _imageKey = 0;

  void _downloadImage(String url) async {
    debugPrintCustom('Clicked index with url $url');
    try {
      await NetworkAssetBundle(Uri.parse(url)).load("");
      // Trigger a reload by updating the key
      setState(() {
        _imageKey++;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
              'Failed to download image. Please check your internet connection!'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        if (widget.imagePaths.isEmpty)
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(35)),
              gradient: LinearGradient(
                colors: [kPrimaryColor, Colors.blue],
                begin: Alignment.topLeft,
                end: Alignment.bottomCenter,
              ),
            ),
          )
        else
          CarouselSlider.builder(
            carouselController: _controller,
            itemCount: widget.imagePaths.length,
            itemBuilder: (context, index, realIndex) {
              return Container(
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(35)),
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(35)),
                  child: Stack(
                    children: [
                      const LoadingShimmer(
                        shimmerWidgets: [
                          ShimmerBox(flex: 1, widthFactor: 1),
                        ],
                      ),
                      Image.network(
                        widget.imagePaths[index],
                        key: ValueKey<int>(_imageKey),
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) {
                            // The [WidgetsBinding.instance.addPostFrameCallback((_)]
                            // defers the setState call until after the frame is complete
                            // The error encountered occured because the setState
                            // call is being triggered during the widget build process,
                            // which is not allowed by Flutter's framework.
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              if (mounted) {
                                setState(() {
                                  isLoading = false;
                                });
                              }
                            });
                            return child;
                          }
                          return Center(
                            child: CircularProgressIndicator(
                              color: kPrimaryColor,
                              value: loadingProgress.expectedTotalBytes != null
                                  ? loadingProgress.cumulativeBytesLoaded /
                                      (loadingProgress.expectedTotalBytes ?? 1)
                                  : null,
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) {
                          debugPrintCustom(
                              'Image loading error: $error.toString()');
                          return Center(
                            child: Container(
                              width: double.infinity,
                              height: double.infinity,
                              decoration: const BoxDecoration(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(35)),
                                gradient: LinearGradient(
                                  colors: [kPrimaryColor, Colors.blue],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomCenter,
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.error,
                                    color: Colors.red,
                                  ),
                                  const SizedBox(height: 10),
                                  ElevatedButton(
                                    onPressed: () => _downloadImage(
                                        widget.imagePaths[index + 1]),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: kWhiteColor,
                                      foregroundColor: kDarkBlackColor,
                                    ),
                                    child: const Text('Tap to Refresh!'),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
            options: CarouselOptions(
              height: 590.0,
              viewportFraction: 1,
              enableInfiniteScroll: false,
              enlargeCenterPage: false,
              autoPlay: false,
              onPageChanged: (index, reason) {
                widget.pageNotifier.value = index;
              },
            ),
          ),
        Positioned.fill(
          child: Visibility(
            visible: widget.imagePaths.length > 1,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => _controller.previousPage(),
                    child: Container(
                      color: Colors.transparent,
                    ),
                  ),
                ),
                const Gap(150.0),
                Expanded(
                  child: GestureDetector(
                    onTap: () => _controller.nextPage(),
                    child: Container(
                      color: Colors.transparent,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
