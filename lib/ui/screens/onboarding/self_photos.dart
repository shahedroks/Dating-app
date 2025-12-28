import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/services/api_service.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:tutoke_app/ui/screens/onboarding/compliance.dart';
import 'package:tutoke_app/ui/widgets/image_picker.dart';
import 'package:tutoke_app/ui/widgets/papers/onboarding_paper.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

class SelfPhotos extends StatefulWidget {
  const SelfPhotos({super.key});

  @override
  State<SelfPhotos> createState() => _SelfPhotosState();
}

// TODO: add functionality to add multiple images at a single instance

class _SelfPhotosState extends State<SelfPhotos> {
  int _imageCount = 0;
  List<File> _selectedImages = [];

  void _updateImageCount(int count) {
    setState(() {
      _imageCount = count;
    });
  }

  void _updateSelectedImages(List<File> images) {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    userProvider.setImages(images);
    setState(() {
      _selectedImages = images;
      _imageCount = images.length;
    });
  }

  Future<void> _onContinuePressed(BuildContext context) async {
    final userProvider = Provider.of<UserProvider>(context, listen: false);

    if (userProvider.images != null && userProvider.images!.length >= 2) {
      debugPrintCustom('Image Count: ${userProvider.images!.length}');
      debugPrintCustom('Selected Images: ${userProvider.images}');

      try {
        await ApiService.uploadProfileImages(context);

        if (!context.mounted) return;
        debugPrintCustom('Image succesfully sent....');
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const Compliance()),
        );
      } catch (e) {
        debugPrintCustom('Image upload failed: $e');
        if (!context.mounted) return;
        Fluttertoast.showToast(
          msg: "Image upload failed: $e",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0,
        );
      }
    } else {
      debugPrintCustom('Image Count: ${userProvider.images?.length ?? 0}');
      Fluttertoast.showToast(
        msg: "Please select at least two images.",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.black,
        textColor: Colors.white,
        fontSize: 16.0,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingPaper(
      title: 'Show your best self 📸',
      description:
          'Upload up to six of your best photos to make a fantastic first impression. Let your personality shine.',
      body: ImagePickerWidget(
        maxImages: 6,
        onImageCountUpdated: _updateImageCount,
        onImagesSelected:
            _updateSelectedImages, // callback to update selected images
      ),
      onContinuePressed: () => _onContinuePressed(context),
    );
  }
}
