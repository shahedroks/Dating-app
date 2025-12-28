import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tutoke_app/controllers/message_controller.dart';
import 'package:tutoke_app/models/chat_message_model.dart';
import 'package:tutoke_app/models/user_data_model.dart';
import 'package:tutoke_app/providers/user_provider.dart';
import 'package:tutoke_app/services/live_chat_service.dart';
import 'package:tutoke_app/ui/components/avatar/user_avatar.dart';
import 'package:tutoke_app/ui/screens/discovery/screens/user_detail_view.dart';
import 'package:tutoke_app/ui/screens/discovery/widgets/user_details_widgets/report_modal/report_modal.dart';
import 'package:tutoke_app/ui/widgets/custom_modal_bottom_sheet.dart';
import 'package:tutoke_app/ui/widgets/papers/back_box_with_title_center.dart';
import 'package:tutoke_app/util/constants/colors.dart';
import 'package:tutoke_app/util/helpers/debug_utils.dart';
import 'package:tutoke_app/util/helpers/capitalize_first_letter.dart';

// N/B: Calling _scrollToBottom() directly after setState() may not allow the widget
// to fully update first. Wrapping _scrollToBottom in a PostFrameCallback ensures
// that it runs after the widget rebuilds.
class ChatDetailScreen extends StatefulWidget {
  final UserDataModel userData;
  final bool isOnline;

  const ChatDetailScreen({
    super.key,
    required this.userData,
    required this.isOnline,
  });

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final TextEditingController _messageController = TextEditingController();
  final Duration typingDelay = const Duration(milliseconds: 500);
  final List<ChatMessageModel> messages = [];
  late ScrollController _scrollController;
  late String currentUserId;
  bool showKeyboardIcon = false;
  bool _isTyping = false;
  bool isLoading = true;
  Timer? _typingTimer;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        _scrollController.animateTo(
          _scrollController.position.minScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      });
    }
  }

  void _initialize() {
    _scrollController = ScrollController();
    currentUserId =
        Provider.of<UserProvider>(context, listen: false).id.toString();

    _loadInitialMessages();
    _setupMessageListener();
    _setupScrollController();
  }

  void _setupMessageListener() {
    LiveChatSocketService().messagesStream.listen((message) {
      var payload = message as Map<String, dynamic>;
      var room = payload['room'];
      var data = payload['data'] as Map<String, dynamic>;
      debugPrintCustom("Room message: $room ");
      debugPrintCustom("Data message: $data");

      if (widget.userData.id.toString() != data['userId'] &&
          widget.userData.room.toString() == room) {
        _handleIncomingMessage(data);
      }
    });
  }

  void _setupScrollController() {
    _scrollController.addListener(() {
      if (_scrollController.position.atEdge &&
          _scrollController.position.pixels != 0 &&
          !_scrollController.position.isScrollingNotifier.value) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      }
    });
  }

  Future<void> _loadInitialMessages() async {
    try {
      final fetchedMessages = await MessageController.fetchMessagesById(
        context,
        widget.userData.id.toString(),
        currentUserId,
      );
      setState(() {
        messages.addAll(fetchedMessages);
        isLoading = false;
      });
      _scrollToBottom();
    } catch (error) {
      debugPrintCustom('Error loading initial messages: $error');
    }
  }

  void _handleIncomingMessage(Map<String, dynamic> content) {
    debugPrintCustom('Content received $content');
    if (content['type'] == 'typing' || content['type'] == 'stopped_typing') {
      _setTypingIndicator(content['type'] == 'typing');
      return;
    }

    ChatMessageModel newMessage = ChatMessageModel(
      messageId: DateTime.now().millisecondsSinceEpoch.toString(),
      messageContent: content['message'],
      senderId: currentUserId,
      receiverId: widget.userData.id.toString(),
      messageType: "receiver",
      timestamp: DateTime.now(),
    );

    // If the message is of type 'text', check for duplicates
    if (content['type'] == 'text') {
      bool isDuplicate = messages.isNotEmpty &&
          messages[0].messageContent == newMessage.messageContent &&
          messages[0].senderId == newMessage.senderId;

      if (isDuplicate) {
        debugPrintCustom(
            'Duplicate text message detected and ignored: ${newMessage.messageContent}');
        return; // Ignore this message
      }
    }

    // Add new, unique message
    setState(() {
      messages.insert(0, newMessage); // Add the message at the beginning
    });
    _scrollToBottom();
  }

  void _setTypingIndicator(bool isTyping) {
    setState(() {
      _isTyping = isTyping;
    });
    _typingTimer?.cancel();
    if (isTyping) {
      _typingTimer = Timer(const Duration(seconds: 3), () {
        setState(() {
          _isTyping = false;
        });
      });
    }
  }

  void _sendMessage() {
    String messageContent = _messageController.text.trim();
    if (messageContent.isNotEmpty) {
      var newMessage = _createMessageModel(messageContent, "text");
      LiveChatSocketService()
          .sendMessageToRoom(widget.userData.room.toString(), {
        'message': messageContent,
        'userId': widget.userData.id.toString(),
        'type': 'text',
      });

      setState(() {
        messages.insert(0, newMessage); // Add new message at the beginning
      });
      _messageController.clear();
      _scrollToBottom();

      // Cancel typing indicator if active
      _typingTimer?.cancel();
      _debounce?.cancel();

      // Send stopped typing event to reset the indicator
      _sendTypingEvent('stopped_typing');
    }
  }

  ChatMessageModel _createMessageModel(String content, String type) {
    return ChatMessageModel(
      messageId: DateTime.now().millisecondsSinceEpoch.toString(),
      messageContent: content,
      senderId: currentUserId,
      receiverId: widget.userData.id.toString(),
      messageType: type,
      timestamp: DateTime.now(),
    );
  }

  void _onTextChanged(String text) {
    _debounce?.cancel();
    _debounce = Timer(typingDelay, () {
      _sendTypingEvent(text.isEmpty ? 'stopped_typing' : 'typing');
    });
  }

  void _sendTypingEvent(String status) {
    LiveChatSocketService().sendMessageToRoom(widget.userData.room.toString(), {
      'message': '',
      'userId': widget.userData.id.toString(),
      'type': status,
    });
  }

  Widget _buildBody() {
    if (isLoading) {
      return _buildLoadingShimmer();
    } else {
      return _messsageBox();
    }
  }

  Widget _buildLoadingShimmer() {
    return Expanded(
      child: Stack(
        children: [
          // Background image
          Container(
            decoration: BoxDecoration(
              image: const DecorationImage(
                image: AssetImage('assets/images/cooking_bg.png'),
                opacity: 0.12,
                fit: BoxFit.cover,
              ),
              borderRadius: BorderRadius.circular(28),
            ),
          ),

          // ListView.builder(
          //   padding: const EdgeInsets.only(top: 8),
          //   reverse: false, // Mimic the reversed layout of the chat
          //   itemCount: 5, // Display 5 shimmer items while loading
          //   itemBuilder: (BuildContext context, int index) {
          //     // Alternate alignment to mimic sender and receiver messages
          //     bool isReceiver = index % 2 == 0;
          //     return Align(
          //       alignment: isReceiver ? Alignment.topLeft : Alignment.topRight,
          //       child: Padding(
          //         padding: const EdgeInsets.symmetric(
          //             vertical: 4.0, horizontal: 14.0),
          //         child: _buildShimmerMessageBubble(isReceiver),
          //       ),
          //     );
          //   },
          // ),
        ],
      ),
    );
  }

  Widget _buildShimmerMessageBubble(bool isReceiver) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: isReceiver
            ? const BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
                bottomRight: Radius.circular(10),
              )
            : const BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
                bottomLeft: Radius.circular(10),
              ),
        color: Colors.grey[100],
      ),
      child: Shimmer.fromColors(
        baseColor: Colors.grey[500]!,
        highlightColor: Colors.grey[300]!,
        child: SizedBox(
          width: isReceiver ? 200 : 150, // Vary width for sender and receiver
          height: 20,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _typingTimer?.cancel();
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BackBoxWithTitle(
      padding: const EdgeInsets.only(bottom: 8, left: 0, right: 0),
      centerTitle: false,
      titleSpacing: 1.0,
      title: _chatTitle(),
      actions: [_menuButton()],
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Column(
          children: [_buildBody(), const Gap(8), _writeMessage()],
        ),
      ),
    );
  }

  Widget _menuButton() {
    return InkWell(
      onTap: () => showCustomModalBottomSheet(
          context,
          ReportModal(
            userId: widget.userData.id.toString(),
            name: widget.userData.name,
            isMatched: true,
          )),
      child: Padding(
        padding: const EdgeInsets.only(right: 12.0),
        child: SvgPicture.asset('assets/svgs/menu-vertical.svg'),
      ),
    );
  }

  Widget _chatTitle() {
    return GestureDetector(
      onTap: () async {
        final signal =
            await Navigator.push(context, MaterialPageRoute(builder: (_) {
          return UserDetailView(
            userData: widget.userData,
            isMatched: true,
          );
        }));
        if (signal is bool && signal) Navigator.pop(context, true);
      },
      child: Row(
        children: [
          UserAvatar(
            imagePath: widget.userData.imageAssetPaths.isNotEmpty
                ? widget.userData
                    .imageAssetPaths[0] // Use the first image if available
                : '',
            backgroundColor: kLightGreyColor,
            radius: 20,
          ),
          const Gap(12), 
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                capitalizeFirstLetter(widget.userData.name),
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Poppins',
                ),
              ),
              const Gap(4),
              Text(
                _isTyping
                    ? 'Typing...'
                    : (widget.isOnline ? 'Online' : "Last Seen 1h ago"),
                style: const TextStyle(
                  color: kPaleGreyColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'Poppins',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _messsageBox() {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          image: const DecorationImage(
            image: AssetImage('assets/images/cooking_bg.png'),
            opacity: 0.12,
            fit: BoxFit.cover,
          ),
          borderRadius: BorderRadius.circular(28),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: Align(
            alignment: Alignment.topCenter,
            child: ListView.builder(
              controller: _scrollController,
              reverse: true,
              shrinkWrap: true,
              itemCount: messages.length,
              itemBuilder: (context, index) => _messageBubble(messages[index]),
            ),
          ),
        ),
      ),
    );
  }

  Widget _messageBubble(ChatMessageModel message) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      alignment: message.messageType == "receiver"
          ? Alignment.topLeft
          : Alignment.topRight,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.60,
        ),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              blurRadius: 1,
              color: Colors.black.withOpacity(0.05),
              offset: const Offset(0, 0.5),
            )
          ],
          borderRadius: message.messageType == "receiver"
              ? const BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                  bottomRight: Radius.circular(10))
              : const BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                  bottomLeft: Radius.circular(10)),
          color:
              message.messageType == "receiver" ? kWhiteColor : kLightGreyColor,
        ),
        child: Text(
          message.messageContent,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w400,
            fontFamily: 'Inter',
            color: message.messageType == "receiver"
                ? kPrimaryBlackColor
                : kChatTextColor,
          ),
        ),
      ),
    );
  }

  Widget _writeMessage() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _messageController,
            minLines: 1,
            maxLines: 3,
            decoration: InputDecoration(
              filled: true,
              fillColor: kChatBackgroundColor,
              contentPadding: const EdgeInsets.all(12.0),
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none),
              prefixIcon: GestureDetector(
                onTap: () =>
                    setState(() => showKeyboardIcon = !showKeyboardIcon),
                child: Icon(
                  showKeyboardIcon
                      ? Icons.keyboard_outlined
                      : Icons.emoji_emotions_outlined,
                  color: kPaleGreyColor,
                ),
              ),
              hintText: 'Write Message',
              hintStyle: const TextStyle(color: kPaleGreyColor),
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none),
            ),
            onChanged: _onTextChanged,
          ),
        ),
        const Gap(6),
        _sendButton(),
      ],
    );
  }

  Widget _sendButton() {
    return Container(
      decoration:
          const BoxDecoration(color: kPrimaryColor, shape: BoxShape.circle),
      child: IconButton(
        iconSize: 20,
        icon: SvgPicture.asset('assets/svgs/message-send.svg'),
        color: kPrimaryColor,
        onPressed: _sendMessage,
      ),
    );
  }
}
