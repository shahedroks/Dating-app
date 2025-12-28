import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';
import 'package:tutoke_app/main.dart';
import 'package:tutoke_app/models/user_data_model.dart';
import 'package:tutoke_app/ui/components/buttons/solid_button.dart';
import 'package:tutoke_app/ui/screens/discovery/screens/user_message_detail_screen.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:tutoke_app/util/helpers/avatar_image_utils.dart';

class ItsAMatchOverlay {
  final BuildContext context;
  final VoidCallback? onDismissed;
  OverlayEntry? _overlayEntry;

  ItsAMatchOverlay(this.context, {this.onDismissed});

  // Method to show the overlay with user data
  void show(UserDataModel userData) {
    if (_overlayEntry != null) return;

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned.fill(
        child: Material(
          color: Colors.transparent,
          child: _ItsAMatchOverlayContent(
            userData: userData,
            onDismiss: _hideOverlay,
          ),
        ),
      ),
    );

    OverlayState? overlayState = navigatorKey.currentState?.overlay;
    if (overlayState != null) {
      overlayState.insert(_overlayEntry!);
    }
  }

  void _hideOverlay() {
    if (_overlayEntry != null) {
      _overlayEntry?.remove();
      _overlayEntry = null;
      onDismissed?.call();
    }
  }
}

class _ItsAMatchOverlayContent extends StatefulWidget {
  final UserDataModel userData;
  final VoidCallback? onDismiss;

  const _ItsAMatchOverlayContent({
    required this.userData,
    this.onDismiss,
  });

  @override
  _ItsAMatchOverlayContentState createState() =>
      _ItsAMatchOverlayContentState();
}

class _ItsAMatchOverlayContentState extends State<_ItsAMatchOverlayContent> {
  bool _textVisible = false;

  @override
  void initState() {
    super.initState();
    // Delay the appearance of the text elements and close button
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _textVisible = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: _textVisible ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 300),
      child: Stack(
        children: [
          // Background decorations
          _buildBackground(),
          SafeArea(
            child: Stack(
              children: [
                Center(
                  child: AnimatedOpacity(
                    opacity: _textVisible ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 500),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Congratulations!',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Gap(8),
                        AnimatedSlide(
                          offset:
                              _textVisible ? Offset.zero : const Offset(0, 0.2),
                          duration: const Duration(milliseconds: 1250),
                          curve: Curves.easeInOut,
                          child: const Text(
                            "It's Bread and Butter",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        const Gap(32),
                        AnimatedOpacity(
                          opacity: _textVisible ? 1.0 : 0.0,
                          duration: const Duration(milliseconds: 1500),
                          child: _buildProfileImage(),
                        ),
                        const Gap(16),
                        AnimatedOpacity(
                          opacity: _textVisible ? 1.0 : 0.0,
                          duration: const Duration(milliseconds: 500),
                          child: AnimatedSlide(
                            offset: _textVisible
                                ? Offset.zero
                                : const Offset(0, 0.1),
                            duration: const Duration(milliseconds: 1000),
                            curve: Curves.easeInOut,
                            child: Column(
                              children: [
                                Text(
                                  'You and ${widget.userData.name} \nhave liked each other.',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    height: 1.3,
                                  ),
                                ),
                                const Gap(28),
                                _buildButtons(),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  right: 20,
                  child: AnimatedOpacity(
                    opacity: _textVisible ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 300),
                    child: _buildCloseButton(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackground() {
    final screenSize = MediaQuery.of(context).size;
    final backgroundImageWidth = screenSize.width.toInt();
    final backgroundImageHeight = screenSize.height.toInt();

    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/dust.png'),
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              opacity: 0.1,
              image: ResizeImage(
                const AssetImage('assets/images/cooking_bg.png'),
                width: backgroundImageWidth,
                height: backgroundImageHeight,
              ),
            ),
          ),
        ),
        // Container(
        //   decoration: const BoxDecoration(
        //     image: DecorationImage(
        //       fit: BoxFit.fill,
        //       image: AssetImage('assets/images/circle_patterns.png'),
        //     ),
        //   ),
        // ),
      ],
    );
  }

  Widget _buildProfileImage() {
    final screenSize = MediaQuery.of(context).size;
    final profileImageWidth = (screenSize.width * 0.4).toInt();
    final profileImageHeight = (screenSize.height * 0.3).toInt();
    final imageUrl = widget.userData.imageAssetPaths.isNotEmpty
        ? widget.userData.imageAssetPaths[0]
        : null;

    return Container(
      height: profileImageHeight.toDouble(),
      width: profileImageWidth.toDouble(),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: imageUrl != null
            ? DecorationImage(
                image: NetworkImage(imageUrl),
                fit: BoxFit.cover,
              )
            : null,
      ),
      child: imageUrl == null
          ? AvatarUtils.buildGradientPlaceholder(
              width: profileImageWidth.toDouble(),
              height: profileImageHeight.toDouble(),
              borderRadius: 20.0,
            )
          : null,
    );
  }

  Widget _buildButtons() {
    return Column(
      children: [
        SolidButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ChatDetailScreen(
                  isOnline: false,
                  userData: widget.userData,
                ),
              ),
            );
            widget.onDismiss?.call();
          },
          bgColor: kPrimaryColor,
          text: 'Send a message',
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 61, vertical: 16),
        ),
        const Gap(16),
        TextButton(
          onPressed: widget.onDismiss,
          child: const Text(
            'Keep Swiping',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: kPrimaryBlackColor,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCloseButton() {
    return GestureDetector(
      onTap: widget.onDismiss,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white,
            width: 4,
          ),
          color: kPrimaryColor,
        ),
        child: const Icon(
          Icons.close,
          color: Colors.white,
          size: 20,
        ),
      ),
    );
  }
}
