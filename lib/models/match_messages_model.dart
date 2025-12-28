enum MessageStatus { notSent, notViewed, viewed }

enum ChatMessageType { text, image, audio, video }

class MatchConversationListModel {
  final String name;
  final bool isOnline;
  final String message;
  final String imagePath;
  final int msgCount;
  final String timestamp;

  MatchConversationListModel(
      {required this.name,
      this.isOnline = false,
      required this.message,
      required this.imagePath,
      required this.msgCount,
      required this.timestamp});
}

// TODO: REMOVE AND ADD TO /data FILE

List<MatchConversationListModel> matchConversationList = [
  MatchConversationListModel(
    name: 'Allgo',
    message: 'Hello👋',
    imagePath: 'assets/images/allgo.jpg',
    isOnline: true,
    msgCount: 1,
    timestamp: '10:00',
  ),
  MatchConversationListModel(
    name: 'Motoki',
    message: 'I miss you too...',
    imagePath: 'assets/images/motoki.jpg',
    isOnline: true,
    msgCount: 0,
    timestamp: '10:00',
  ),
  MatchConversationListModel(
    name: 'Vera',
    message: 'I thought you knew',
    imagePath: 'assets/images/vera.jpg',
    isOnline: false,
    msgCount: 0,
    timestamp: '10:00',
  ),
  MatchConversationListModel(
    name: 'Lopez',
    message: 'Hello',
    imagePath: 'assets/images/herieth.jpg',
    isOnline: false,
    msgCount: 0,
    timestamp: '10:00',
  ),
  MatchConversationListModel(
    name: 'Esther',
    message: 'Hello',
    imagePath: 'assets/images/esther.jpg',
    isOnline: false,
    msgCount: 0,
    timestamp: '10:00',
  ),
  MatchConversationListModel(
    name: 'Joely',
    message: 'Hello',
    imagePath: 'assets/images/joely.jpg',
    isOnline: false,
    msgCount: 0,
    timestamp: '10:00',
  ),
  MatchConversationListModel(
    name: 'Anna',
    message: 'Hello',
    imagePath: 'assets/images/anna.jpg',
    isOnline: false,
    msgCount: 0,
    timestamp: '10:00',
  ),
  MatchConversationListModel(
    name: 'Eunice',
    message: 'What an awesome gesture!',
    imagePath: 'assets/images/eunice.jpg',
    isOnline: false,
    msgCount: 0,
    timestamp: '10:00',
  ),
];
