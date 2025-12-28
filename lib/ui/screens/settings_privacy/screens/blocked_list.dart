import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:tutoke_app/enums/block_enum.dart';
import 'package:tutoke_app/models/blocked_user_model.dart';
import 'package:tutoke_app/services/api_service.dart';
import 'package:tutoke_app/ui/components/avatar/user_avatar.dart';
import 'package:tutoke_app/ui/screens/loading/loading_shimmer.dart';
import 'package:tutoke_app/ui/widgets/empty_widget.dart';
import 'package:tutoke_app/ui/widgets/papers/back_box_with_title_center.dart';
import 'package:tutoke_app/ui/widgets/custom_alert_dialog.dart';
import 'package:tutoke_app/ui/components/buttons/outline_button.dart';
import 'package:tutoke_app/ui/components/buttons/solid_button.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';
import 'package:tutoke_app/util/helpers/capitalize_first_letter.dart';

class BlockedList extends StatefulWidget {
  const BlockedList({super.key});

  @override
  State<BlockedList> createState() => _BlockedListState();
}

class _BlockedListState extends State<BlockedList> {
  bool isLoading = true;
  List<BlockedUserModel> blockedUsers = [];

  @override
  void initState() {
    super.initState();
    _loadBlockedUsers();
  }

  @override
  Widget build(BuildContext context) {
    return BackBoxWithTitle(
      title: 'Blocked List',
      centerTitle: true,
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (isLoading) {
      return _buildLoadingShimmer();
    } else if (blockedUsers.isEmpty) {
      return const EmptyWidget(
        title: 'No Blocked Users',
      );
    } else {
      return _buildBlockedUserList();
    }
  }

  Widget _buildLoadingShimmer() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
      itemCount: 5, // Display 5 shimmer items while loading
      itemBuilder: (BuildContext context, int index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: LoadingShimmer(
            shimmerWidgets: [
              Row(
                children: [
                  _buildShimmerAvatar(),
                  const SizedBox(
                      width: 12.0), // Spacing between avatar and text
                  Expanded(child: _buildShimmerText()),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildShimmerAvatar() {
    return Container(
      width: 44.0,
      height: 44.0,
      decoration: BoxDecoration(
        color: Colors.black26,
        borderRadius: BorderRadius.circular(22.0), // Circular for avatar
      ),
    );
  }

  Widget _buildShimmerText() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 16.0,
          width: double.infinity, // Full width
          decoration: BoxDecoration(
            color: Colors.black26,
            borderRadius: BorderRadius.circular(8.0),
          ),
        ),
        const SizedBox(height: 8.0), // Spacing between title and button
        Container(
          height: 12.0,
          width: 100.0, // Fixed width for button shimmer
          decoration: BoxDecoration(
            color: Colors.black26,
            borderRadius: BorderRadius.circular(8.0),
          ),
        ),
      ],
    );
  }

  Widget _buildBlockedUserList() {
    return ListView.builder(
      padding: const EdgeInsets.all(0),
      itemCount: blockedUsers.length,
      itemBuilder: (BuildContext context, int index) {
        final blockedUser = blockedUsers[index];
        return _buildBlockedUserTile(blockedUser);
      },
    );
  }

  Widget _buildBlockedUserTile(BlockedUserModel blockedUser) {
    return ListTile(
      leading: UserAvatar(
        radius: 22,
        imagePath: blockedUser.avatarUrl,
      ),
      title: Text(
        capitalizeFirstLetter(blockedUser.name),
        style: const TextStyle(
          color: Colors.black,
          fontSize: 16.0,
          fontFamily: 'Inter',
          fontWeight: FontWeight.w600,
          height: 0,
        ),
      ),
      trailing: SolidButton(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
        onPressed: () {
          _showConfirmationDialog(context, blockedUser);
        },
        text: 'Unblock',
        textStyle: const TextStyle(
            fontSize: 14.0,
            fontFamily: 'inter',
            fontWeight: FontWeight.w600,
            color: kPrimaryBlackColor),
        textColor: kPrimaryBlackColor,
        bgColor: kPrimaryColor,
        fgColor: const Color(0xFFBFF91B),
      ),
    );
  }

  void _showConfirmationDialog(BuildContext context, BlockedUserModel user) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomAlertDialog(
          title: Text(
            'Unblock ${capitalizeFirstLetter(user.name)}?',
            style: const TextStyle(
              fontFamily: 'inter',
              fontSize: 20.0,
              color: kPrimaryBlackColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              UserAvatar(
                radius: 60.0,
                imagePath: user.avatarUrl,
              ),
            ],
          ),
          actions: [
            MyOutlinedButton(
              onPressed: () => _unblockUser(context, user.userId, user.name),
              text: 'Yes',
            ),
            const SizedBox(width: 12.0),
            SolidButton(
              onPressed: () {
                Navigator.pop(context); // Close the dialog
              },
              text: 'No',
              bgColor: Colors.red.shade400,
              textColor: Colors.white,
            ),
          ],
        );
      },
    );
  }

  Future<void> _unblockUser(
      BuildContext context, int userId, String name) async {
    Map<String, dynamic> unblockData = {
      "userId": userId,
      "status": BlockType.active.name.toUpperCase(),
    };
    try {
      await ApiService.blockUserStatus(context, unblockData);
      Fluttertoast.showToast(
        msg: 'Successfully unblocked user ${name.toUpperCase()}',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.black,
        fontSize: 16,
      );

      setState(() {
        blockedUsers.removeWhere((user) => user.userId == userId);
      });
      Navigator.pop(context);
      await _loadBlockedUsers();
    } catch (e) {
      Fluttertoast.showToast(
        msg: 'Failed to unblock user ${name.toUpperCase()}. Please try again!',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        fontSize: 16,
      );
    }
  }

  Future<void> _loadBlockedUsers() async {
    try {
      final fetchedBlockedUsers = await ApiService.blockUserList(context);
      if (!mounted) return;

      debugPrintCustom('Fetched blocked users is $fetchedBlockedUsers');

      if (fetchedBlockedUsers['data'] is List) {
        setState(() {
          blockedUsers = (fetchedBlockedUsers['data'] as List)
              .map<BlockedUserModel>((userJson) =>
                  BlockedUserModel.fromJson(userJson as Map<String, dynamic>))
              .toList();
          isLoading = false;
        });
        debugPrintCustom('Processed blocked users: $blockedUsers');
      } else {
        debugPrintCustom('Unexpected data format: Expected a list of users.');
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      debugPrintCustom('Error loading blocked users: $e');
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }
}
