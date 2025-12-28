import 'package:flutter/material.dart';
import 'package:tutoke_app/ui/components/buttons/outline_button.dart';
import 'package:tutoke_app/ui/components/buttons/solid_button.dart';
import 'package:tutoke_app/ui/widgets/choice_chips/components/choice_chip_selector.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:tutoke_app/util/constants/report_choices.dart';

class ReportUserDialog extends StatefulWidget {
  final dynamic reportedId;
  final String title;
  final String confirmText;
  final String cancelText;
  final Function(String)? onReportUser;
  final VoidCallback? onCancel;

  const ReportUserDialog({
    super.key,
    required this.reportedId,
    this.title = 'Report User',
    this.confirmText = 'Report',
    this.cancelText = 'Cancel',
    this.onReportUser,
    this.onCancel,
  });

  @override
  State<ReportUserDialog> createState() => _ReportUserDialogState();
}

class _ReportUserDialogState extends State<ReportUserDialog> {
  late List<String> selectedReportItem;

  @override
  void initState() {
    super.initState();
    selectedReportItem = [];
  }

  void _handleReportSelection(List<String> selectedChoices) {
    setState(() {
      selectedReportItem = selectedChoices;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      surfaceTintColor: kWhiteColor,
      backgroundColor: kWhiteColor,
      title: Text(widget.title),
      titleTextStyle: const TextStyle(
        color: kPrimaryBlackColor,
        fontSize: 24.0,
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w600,
      ),
      // TODO: intiallySelectedChoices must be passed to this component for it to function otherwise we get the error
      // Unsupported operation: Cannot clear an unmodifiable list
      // Force the initiallySelectedChoices to be required
      content: ChoiceChipSelector(
        title: '',
        isTitle: false,
        choices: List<String>.from(reportUserChoices),
        onSelectionChanged: _handleReportSelection,
        initiallySelectedChoices: selectedReportItem,
        isMultipleSelection: false,
      ),
      actions: <Widget>[
        SolidButton(
          textColor: kWhiteColor,
          onPressed: () async {
            if (widget.onReportUser != null && selectedReportItem.isNotEmpty) {
              widget.onReportUser!(selectedReportItem[0]);
            }
          },
          text: widget.confirmText,
        ),
        const SizedBox(width: 6.0),
        MyOutlinedButton(
          onPressed: () async {
            if (widget.onCancel != null) {
              widget.onCancel!(); // Call the onCancel callback if provided
            } else {
              Navigator.pop(
                  context); // Close the dialog if no onCancel callback is provided
            }
          },
          text: widget.cancelText,
          textColor: kPrimaryBlackColor,
          borderColor: kLightGreyColor,
        ),
      ],
      actionsAlignment: MainAxisAlignment.center,
    );
  }
}
