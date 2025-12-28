import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gap/gap.dart';
import 'package:tutoke_app/enums/swipe_direction_enum.dart';
import 'package:tutoke_app/services/api_service.dart';
import 'package:tutoke_app/ui/screens/discovery/widgets/user_details_widgets/report_modal/report_dialog.dart';
import 'package:tutoke_app/ui/widgets/dialogs/confirmation_dialog.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

class ReportModal extends StatefulWidget {
  final String name;
  final dynamic userId;
  final bool isMatched;

  const ReportModal({
    super.key,
    required this.userId,
    required this.name,
    this.isMatched = false,
  });

  @override
  State<ReportModal> createState() => _ReportModal();
}

class _ReportModal extends State<ReportModal> {
  @override
  Widget build(BuildContext context) {
    debugPrintCustom('userid ${widget.userId}');

    return Container(
      constraints: const BoxConstraints(minHeight: 50),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildAction(
              title: 'Report',
              onTap: () => _showReportConfirmationDialog(
                context,
                title: 'Report',
              ),
            ),
            if (widget.isMatched) ...[
              const Gap(24),
              _buildAction(
                title: 'Unmatch',
                onTap: () => _unmatchUser(
                  context,
                  'Unmatch',
                  'Are you sure you want to unmatch the user ${widget.name.toUpperCase()}?\nTheir profile will disappear from your matches. We will not notify them about anything.',
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }

  // Show General Confirmation Dialog
  void _showConfirmationDialog(BuildContext context,
      {required String title,
      required String content,
      VoidCallback? onConfirm}) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return ConfirmationDialog(
          title: title,
          content: content,
          onConfirm: onConfirm ?? () {},
        );
      },
    );
  }

  // Show Report Confirmation dialog
  void _showReportConfirmationDialog(BuildContext context,
      {required String title}) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return ReportUserDialog(
          reportedId: widget.userId,
          onReportUser: (selectedReason) async {
            final userReportedData = {
              "userId": widget.userId.toString(),
              "reason": selectedReason.toString(),
            };

            // handle the report submission (e.g., send to API)
            debugPrintCustom('Report User: $userReportedData');
            try {
              await ApiService.reportUser(context, userReportedData);
              Fluttertoast.showToast(
                msg: 'Successfully reported user ${widget.name.toUpperCase()}',
                toastLength: Toast.LENGTH_SHORT,
                gravity: ToastGravity.BOTTOM,
                backgroundColor: Colors.black,
                fontSize: 16,
              );

              if (!context.mounted) return;
              Navigator.pop(context);
            } catch (e) {
              Fluttertoast.showToast(
                msg: 'Failed to report user. Please try again!',
                toastLength: Toast.LENGTH_SHORT,
                gravity: ToastGravity.BOTTOM,
                backgroundColor: Colors.red,
                fontSize: 16,
              );
            }
          },
        );
      },
    );
  }

  // Unmatch user function
  void _unmatchUser(BuildContext context, String title, String content) {
    _showConfirmationDialog(
      context,
      title: title,
      content: content,
      onConfirm: () async {
        Map<String, dynamic> unmatchData = {
          "userId": widget.userId,
          "swipe": SwipeDirection.left.name.toUpperCase(),
        };
        try {
          await ApiService.unmatchUser(context, unmatchData);
          Fluttertoast.showToast(
            msg: 'Successfully unmatched user ${widget.name.toUpperCase()}',
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: Colors.black,
            fontSize: 16,
          );
          if (!context.mounted) return;
          _closeModals(context, count: 2);
        } catch (e) {
          debugPrintCustom('message $e');
          Fluttertoast.showToast(
            msg:
                'Failed to unmatch user ${widget.name.toUpperCase()}. Please try again!',
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: Colors.red,
            fontSize: 16,
          );
        }
      },
    );
  }

  // Close dialogs and modal sheets
  void _closeModals(BuildContext context, {int count = 2}) {
    // Loop through and pop `count` number of screens/modals
    for (int i = 0; i < count; i++) {
      Navigator.pop(context);
    }

    // Finally, pop and pass `true` to signal an action was performed
    Navigator.pop(context, true);
  }
}

Widget _buildAction({
  required String title,
  VoidCallback? onTap,
}) {
  return InkWell(
    onTap: onTap,
    child: Text(
      title,
      style: const TextStyle(
        color: kPrimaryBlackColor,
        fontSize: 20,
        fontFamily: 'Inter',
        fontWeight: FontWeight.w500,
      ),
    ),
  );
}
