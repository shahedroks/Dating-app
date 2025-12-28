import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tutoke_app/ui/widgets/custom_alert_dialog.dart';
import 'package:tutoke_app/ui/components/buttons/outline_button.dart';
import 'package:tutoke_app/util/constants/colors.dart';

class ImagePickerWidget extends StatefulWidget {
  final int maxImages; // Maximum number of images
  final ValueChanged<int>?
      onImageCountUpdated; // Callback to notify parent about image count
  final List<File>? initialImages; // Initial list of images
  final ValueChanged<List<File>>?
      onImagesSelected; // Callback to notify parent about selected images

  const ImagePickerWidget({
    super.key,
    this.maxImages = 6,
    this.onImageCountUpdated,
    this.initialImages,
    this.onImagesSelected,
  });

  @override
  State<ImagePickerWidget> createState() => _ImagePickerWidget();
}

class _ImagePickerWidget extends State<ImagePickerWidget> {
  final List<File> _images = [];

  @override
  void initState() {
    super.initState();
    _retrieveLostData(); // Call method to retrieve lost data when the widget initializes
    if (widget.initialImages != null) {
      _images.addAll(widget.initialImages!);
      _updateImageCount();
    }
  }

  void _updateImageCount() {
    if (widget.onImageCountUpdated != null) {
      widget.onImageCountUpdated!(_images.length);
    }
    if (widget.onImagesSelected != null) {
      widget.onImagesSelected!(
          _images); // Call the callback with the selected images
    }
  }

  Future<void> _retrieveLostData() async {
    final LostDataResponse response = await ImagePicker().retrieveLostData();
    if (response.isEmpty) {
      return;
    }
    if (response.file != null) {
      setState(() {
        _images.add(File(response.file!.path));
        _updateImageCount();
      });
    } else if (response.files != null) {
      setState(() {
        for (var file in response.files!) {
          _images.add(File(file.path));
        }
        _updateImageCount();
      });
    } else {
      // Handle other types of lost data as needed
    }
  }

  Future<void> _pickImage(ImageSource source, {int? replaceIndex}) async {
    final picker = ImagePicker();
    final pickedImage = await picker.pickImage(source: source);

    if (pickedImage != null) {
      setState(() {
        if (replaceIndex != null &&
            replaceIndex >= 0 &&
            replaceIndex < _images.length) {
          _images[replaceIndex] = File(pickedImage.path);
        } else {
          _images.add(File(pickedImage.path));
        }
        _updateImageCount();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final int maxAllowedImages = widget.maxImages;
    final int totalImages =
        _images.length + (widget.initialImages?.length ?? 0);

    return SingleChildScrollView(
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 8,
          mainAxisSpacing: 12,
        ),
        itemCount:
            totalImages < maxAllowedImages ? totalImages + 1 : totalImages,
        itemBuilder: (BuildContext context, int index) {
          if (index < _images.length) {
            return _buildImageBox(index);
          } else {
            return totalImages < maxAllowedImages
                ? _buildAddBox()
                : const SizedBox.shrink();
          }
        },
      ),
    );
  }

  Widget _buildImageBox(int index) {
    return GestureDetector(
      onTap: () {
        // Implement any action when the image box is tapped (optional).
        _showImagePickerDialog(replaceIndex: index);
      },
      child: Container(
        width: 100,
        height: 136,
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(8),
          image: DecorationImage(
            image: FileImage(_images[index]),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Widget _buildAddBox() {
    return GestureDetector(
      onTap: () {
        _showImagePickerDialog();
      },
      child: Container(
        width: 100,
        height: 136,
        decoration: ShapeDecoration(
          color: const Color(0xFFF5F6FA),
          shape: RoundedRectangleBorder(
            side: const BorderSide(width: 1, color: kLightGreyColor),
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        child: const Icon(
          Icons.add,
          size: 25,
          color: kLightGreyColor,
        ),
      ),
    );
  }

  Future<void> _showImagePickerDialog({int? replaceIndex}) async {
    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomAlertDialog(
          title: const Text(
            "Pick Image From",
            style: TextStyle(
              color: kPrimaryBlackColor,
              fontSize: 20,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w600,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: double.infinity,
                child: MyOutlinedButton(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 18),
                  onPressed: () async {
                    _pickImage(ImageSource.gallery, replaceIndex: replaceIndex);
                    Navigator.of(context).pop();
                  },
                  text: 'Gallery',
                ),
              ),
              const SizedBox(height: 27.0),
              SizedBox(
                width: double.infinity,
                child: MyOutlinedButton(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 18),
                  onPressed: () async {
                    _pickImage(ImageSource.camera, replaceIndex: replaceIndex);
                    Navigator.of(context).pop();
                  },
                  text: 'Camera',
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
