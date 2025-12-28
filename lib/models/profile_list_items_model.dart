import 'package:flutter/material.dart';

class ProfileListItemModel {
  final String name;
  final String description;
  final String leadingIcon;
  final bool isAvatar; // determine if leading should be an avatar
  final bool navigate; // determine if the item is navigatable or drawer
  final Widget? targetWidget;
  final Widget? trailingIcon;
  final String? identifier;
  final Widget? modalWidget;
  final Widget? dialogWidget;

  ProfileListItemModel({
    required this.name,
    required this.description,
    required this.leadingIcon,
    this.identifier,
    this.isAvatar = false,
    this.navigate = false,
    this.targetWidget,
    this.trailingIcon,
    this.modalWidget,
    this.dialogWidget,
  });
}
