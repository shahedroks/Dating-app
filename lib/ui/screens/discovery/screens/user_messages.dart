import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:tutoke_app/controllers/match_controller.dart';
import 'package:tutoke_app/controllers/message_controller.dart';
import 'package:tutoke_app/models/conversation_row_model.dart';
import 'package:tutoke_app/models/match_model.dart';
import 'package:tutoke_app/models/user_data_model.dart';
import 'package:tutoke_app/ui/components/avatar/user_avatar_online_indicator.dart';
import 'package:tutoke_app/ui/screens/discovery/screens/user_message_detail_screen.dart';
import 'package:tutoke_app/ui/screens/discovery/widgets/user_messages_widgets/user_messages_shimmer_widgets.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';

class UserMessages extends StatefulWidget {
  const UserMessages({super.key});

  @override
  State<UserMessages> createState() => _UserMessagesState();
}

class _UserMessagesState extends State<UserMessages> {
  bool isLoading = true;
  List<UserMatchModel> matches = [];
  List<UserDataModel> userData = [];
  List<ConversationRowModel> matchConversationList = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() async {
    await Future.wait([
      _loadMatches(),
      _loadConversationRow(),
    ]);

    _filterMatches();

    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _loadMatches() async {
    final matchData = await MatchController.loadMatches(context);
    if (mounted) {
      setState(() {
        matches = matchData;
      });
    }
  }

  Future<void> _loadConversationRow() async {
    final conversationData =
        await MessageController.fetchConversationList(context);
    debugPrintCustom(conversationData.toString());

    if (mounted) {
      setState(() {
        matchConversationList = conversationData;
      });
    }
  }

  void _filterMatches() {
    matches = matches.where((match) {
      return !matchConversationList
          .any((conversation) => conversation.userData.id == match.userData.id);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: isLoading
            ? const ShimmerAppBar()
            : (matches.isNotEmpty
                ? AppBar(
                    automaticallyImplyLeading: false,
                    scrolledUnderElevation: 0.0,
                    surfaceTintColor: Colors.transparent,
                    title: const Text(
                      'Match',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 21.0,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    titleSpacing: 0.0,
                    elevation: 0.0,
                  )
                : null),
        body: isLoading
            ? const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ShimmerMatchesLoading(),
                  SizedBox(height: 20),
                  ShimmerConversationListLoading(),
                ],
              )
            : LayoutBuilder(
                builder:
                    (BuildContext context, BoxConstraints viewportConstraints) {
                  return SingleChildScrollView(
                    clipBehavior: Clip.none,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: viewportConstraints.maxHeight,
                      ),
                      child: IntrinsicHeight(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            if (matches.isNotEmpty) ...[
                              Container(
                                height: 65.0,
                                alignment: Alignment.centerLeft,
                                child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  clipBehavior: Clip.none,
                                  shrinkWrap: true,
                                  itemCount: matches.length,
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    final match = matches[index];
                                    debugPrintCustom(
                                        'Image found ${match.imageAssetPaths[0]}');

                                    return Padding(
                                      padding:
                                          const EdgeInsets.only(right: 10.0),
                                      child: GestureDetector(
                                        onTap: () async {
                                          final signal = await Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  ChatDetailScreen(
                                                isOnline: false,
                                                userData: match.userData,
                                              ),
                                            ),
                                          );

                                          // If result is true, reload the matches
                                          if (signal != null &&
                                              signal is bool &&
                                              signal == true) {
                                            _loadData();
                                          }
                                        },
                                        child: UserAvatarOnlineIndicator(
                                          imagePath: match
                                                  .imageAssetPaths.isNotEmpty
                                              ? match.imageAssetPaths[0]
                                              : '', // Provide a default image if empty
                                          isOnline: match.isOnline,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                              const Gap(20.0)
                            ],
                            if (matches.isEmpty) const Gap(20.0),
                            const Text(
                              'Kitchen Chat',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 21.0,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            //  Text(
                            //   'Messages',
                            //   style: TextStyle(
                            //     color: Colors.black,
                            //     fontSize: matches.isEmpty ? 28.0 : 24.0,
                            //     fontFamily: 'Poppins',
                            //     fontWeight: FontWeight.w500,
                            //   ),
                            // ),
                            const SizedBox(height: 10.0),
                            Expanded(
                              child: SizedBox(
                                height: 120,
                                child: matchConversationList.isNotEmpty
                                    ? ListView.builder(
                                        clipBehavior: Clip.antiAlias,
                                        itemCount: matchConversationList.length,
                                        itemBuilder:
                                            (BuildContext context, int index) {
                                          final sortedList =
                                              matchConversationList
                                                ..sort((a, b) =>
                                                    b.parsedTimestamp.compareTo(
                                                        a.parsedTimestamp));
                                          return buildConversationRow(
                                            context: context,
                                            conversation: sortedList[index],
                                          );
                                        },
                                      )
                                    : const Center(
                                        child: Text(
                                          'No messages yet',
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontFamily: 'Poppins',
                                            fontWeight: FontWeight.w400,
                                            color: Colors.black45,
                                          ),
                                        ),
                                      ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }

  GestureDetector buildConversationRow({
    required BuildContext context,
    required ConversationRowModel conversation,
  }) {
    return GestureDetector(
      onTap: () async {
        final signal = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChatDetailScreen(
              isOnline: conversation.isOnline,
              userData: conversation.userData,
            ),
          ),
        );

        if (signal != null && signal is bool && signal == true) {
          _loadData();
        }
      },
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              UserAvatarOnlineIndicator(
                imagePath: conversation.imagePath,
                isOnline: conversation.isOnline,
                radius: 28.0,
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          conversation.name,
                          style: const TextStyle(
                              color: kPrimaryBlackColor,
                              fontSize: 18,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500),
                        ),
                        Text(
                          conversation.timestamp.toString(),
                          style: TextStyle(
                            fontSize: 12,
                            color: conversation.msgCount > 0
                                ? Colors.red
                                : const Color(0xFF98A1AE),
                          ),
                        ),
                      ],
                    ),
                    const Gap(4.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Text(
                            conversation.message,
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 16,
                              fontWeight: FontWeight.normal,
                              color: kLightBlackColor,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const Gap(14.0),
                        if (conversation.msgCount > 0)
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              Container(
                                width: 20,
                                height: 20,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                    colors: [Colors.red, Colors.red],
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                  ),
                                ),
                              ),
                              Text(
                                conversation.msgCount.toString(),
                                style: const TextStyle(
                                    fontSize: 12, color: kWhiteColor),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Gap(16.0),
        ],
      ),
    );
  }
}
