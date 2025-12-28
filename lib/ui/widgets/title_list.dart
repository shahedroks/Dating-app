import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tutoke_app/models/profile_list_items_model.dart';
import 'package:tutoke_app/ui/components/avatar/user_avatar.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:tutoke_app/ui/widgets/custom_modal_bottom_sheet.dart';

class TitleList extends StatefulWidget {
  final List<ProfileListItemModel> items;
  final String? heading;
  final bool isAvatar;
  final Widget? modalWidget;
  final Widget? dialogWidget;
  final TextStyle? titleTextStyle;
  final TextStyle? descriptionTextStyle;
  final Color? trailingIconColor;

  const TitleList({
    super.key,
    required this.items,
    this.heading,
    this.isAvatar = false,
    this.modalWidget,
    this.dialogWidget,
    this.titleTextStyle,
    this.descriptionTextStyle,
    this.trailingIconColor,
  });

  @override
  State<TitleList> createState() => _TitleListState();
}

class _TitleListState extends State<TitleList> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.heading?.isNotEmpty ?? false)
          Text(
            widget.heading!,
            style: const TextStyle(
              color: kPaleGreyColor,
              fontSize: 14.0,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w600,
            ),
          ),
        ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          padding: const EdgeInsets.all(0),
          itemCount: widget.items.length,
          itemBuilder: (BuildContext context, int index) {
            final item = widget.items[index];
            final showTrailingIcon = (item.targetWidget != null ||
                widget.modalWidget != null ||
                item.modalWidget != null ||
                widget.dialogWidget != null ||
                item.dialogWidget != null);

            return ListTile(
              titleAlignment: ListTileTitleAlignment.center,
              visualDensity: VisualDensity.compact,
              contentPadding: EdgeInsets.zero,
              leading: item.isAvatar
                  ? UserAvatar(
                      radius: 22,
                      imagePath: item.leadingIcon,
                    )
                  : SvgPicture.asset(
                      width: 28.0,
                      height: 26.0,
                      item.leadingIcon,
                      semanticsLabel: '$item.name} section icon',
                    ),
              title: Text(
                item.name,
                style: const TextStyle(
                  color: kPrimaryBlackColor,
                  fontFamily: 'inter',
                  fontWeight: FontWeight.w600,
                ).merge(widget.titleTextStyle),
              ),
              subtitle: item.description.isNotEmpty
                  ? Text(
                      item.description,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF6E7887),
                      ).merge(widget.descriptionTextStyle),
                    )
                  : null,
              trailing: showTrailingIcon
                  ? SvgPicture.asset(
                      'assets/svgs/arrow-right.svg',
                      color: widget.trailingIconColor,
                    )
                  : null,
              onTap: () {
                if (item.targetWidget != null) {
                  // Navigate to the specified widget
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => item.targetWidget!,
                    ),
                  );
                } else if (item.modalWidget != null ||
                    widget.modalWidget != null) {
                  showCustomModalBottomSheet(
                    context,
                    item.modalWidget ?? widget.modalWidget!,
                  );
                } else if (item.dialogWidget != null ||
                    widget.dialogWidget != null) {
                  showDialog<void>(
                    context: context,
                    builder: (BuildContext context) {
                      return item.dialogWidget ?? widget.dialogWidget!;
                    },
                  );
                }
              },
            );
          },
        ),
      ],
    );
  }
}
