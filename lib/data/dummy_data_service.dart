import 'package:tutoke_app/models/user_data_model.dart';
import 'package:tutoke_app/models/match_model.dart';
import 'package:tutoke_app/models/conversation_row_model.dart';
import 'package:tutoke_app/models/chat_message_model.dart';
import 'package:tutoke_app/util/helpers/date_utils.dart';

/// Dummy Data Service - Provides mock data for UI-only mode
class DummyDataService {
  static List<UserDataModel> getDummyUsers() {
    return [
      UserDataModel(
        id: 1,
        name: 'Sarah Johnson',
        age: '26',
        gender: 'Female',
        imageAssetPaths: [
          'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=400',
          'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=400',
        ],
        city: 'Boston',
        distance: '2 km',
        lookingFor: 'Long-term relationship',
        about: 'Love traveling, photography, and trying new restaurants. Looking for someone to share adventures with!',
        height: "5'7\"",
        religion: 'Christian',
        pet: 'Dog lover',
        workout: 'Often',
        drinking: 'Socially',
        smoking: 'No',
        languageChips: {'English': 'assets/svgs/language.svg', 'French': 'assets/svgs/language.svg'},
        educationChips: {'University': 'assets/svgs/education.svg'},
        interestChips: {
          'Photography': 'assets/svgs/interest.svg',
          'Travel': 'assets/svgs/interest.svg',
          'Music': 'assets/svgs/interest.svg'
        },
        room: 'room_1',
      ),
      UserDataModel(
        id: 2,
        name: 'Emily Chen',
        age: '24',
        gender: 'Female',
        imageAssetPaths: [
          'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=400',
          'https://images.unsplash.com/photo-1487412720507-e7ab37603c6f?w=400',
        ],
        city: 'Boston',
        distance: '5 km',
        lookingFor: 'Friendship',
        about: 'Software engineer who loves coding, hiking, and reading. Always up for a good conversation!',
        height: "5'4\"",
        religion: 'Buddhist',
        pet: 'Cat lover',
        workout: 'Sometimes',
        drinking: 'Rarely',
        smoking: 'No',
        languageChips: {'English': 'assets/svgs/language.svg', 'Mandarin': 'assets/svgs/language.svg'},
        educationChips: {'University': 'assets/svgs/education.svg'},
        interestChips: {
          'Coding': 'assets/svgs/interest.svg',
          'Hiking': 'assets/svgs/interest.svg',
          'Reading': 'assets/svgs/interest.svg'
        },
        room: 'room_2',
      ),
      UserDataModel(
        id: 3,
        name: 'Jessica Martinez',
        age: '28',
        gender: 'Female',
        imageAssetPaths: [
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=400',
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400',
        ],
        city: 'Boston',
        distance: '3 km',
        lookingFor: 'Something casual',
        about: 'Yoga instructor and wellness enthusiast. Love meditation, healthy cooking, and beach days.',
        height: "5'6\"",
        religion: 'Spiritual',
        pet: 'Dog lover',
        workout: 'Daily',
        drinking: 'No',
        smoking: 'No',
        languageChips: {'English': 'assets/svgs/language.svg', 'Spanish': 'assets/svgs/language.svg'},
        educationChips: {'University': 'assets/svgs/education.svg'},
        interestChips: {
          'Yoga': 'assets/svgs/interest.svg',
          'Meditation': 'assets/svgs/interest.svg',
          'Cooking': 'assets/svgs/interest.svg'
        },
        room: 'room_3',
      ),
      UserDataModel(
        id: 4,
        name: 'Olivia Brown',
        age: '25',
        gender: 'Female',
        imageAssetPaths: [
          'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=400',
          'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=400',
        ],
        city: 'Boston',
        distance: '7 km',
        lookingFor: 'Long-term relationship',
        about: 'Artist and creative soul. Love painting, museums, and deep conversations about life.',
        height: "5'5\"",
        religion: 'Atheist',
        pet: 'Cat lover',
        workout: 'Sometimes',
        drinking: 'Socially',
        smoking: 'Occasionally',
        languageChips: {'English': 'assets/svgs/language.svg', 'Italian': 'assets/svgs/language.svg'},
        educationChips: {'University': 'assets/svgs/education.svg'},
        interestChips: {
          'Art': 'assets/svgs/interest.svg',
          'Painting': 'assets/svgs/interest.svg',
          'Museums': 'assets/svgs/interest.svg'
        },
        room: 'room_4',
      ),
      UserDataModel(
        id: 5,
        name: 'Sophia Wilson',
        age: '27',
        gender: 'Female',
        imageAssetPaths: [
          'https://images.unsplash.com/photo-1488426862026-3ee34a7d66df?w=400',
          'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=400',
        ],
        city: 'Boston',
        distance: '4 km',
        lookingFor: 'Friendship',
        about: 'Marketing professional. Love fashion, brunch spots, and weekend getaways. Always exploring!',
        height: "5'8\"",
        religion: 'Christian',
        pet: 'Dog lover',
        workout: 'Often',
        drinking: 'Socially',
        smoking: 'No',
        languageChips: {'English': 'assets/svgs/language.svg'},
        educationChips: {'University': 'assets/svgs/education.svg'},
        interestChips: {
          'Fashion': 'assets/svgs/interest.svg',
          'Travel': 'assets/svgs/interest.svg',
          'Food': 'assets/svgs/interest.svg'
        },
        room: 'room_5',
      ),
    ];
  }

  static List<UserDataModel> getDummyLikedByUsers() {
    return [
      UserDataModel(
        id: 6,
        name: 'Amanda Taylor',
        age: '29',
        gender: 'Female',
        imageAssetPaths: [
          'https://images.unsplash.com/photo-1487412720507-e7ab37603c6f?w=400',
        ],
        city: 'Boston',
        distance: '3 km',
        lookingFor: 'Long-term relationship',
        about: 'Teacher and bookworm. Love reading, coffee shops, and meaningful conversations.',
        height: "5'6\"",
        religion: 'Christian',
        pet: 'Cat lover',
        workout: 'Sometimes',
        drinking: 'Socially',
        smoking: 'No',
        languageChips: {'English': 'assets/svgs/language.svg'},
        educationChips: {'University': 'assets/svgs/education.svg'},
        interestChips: {
          'Reading': 'assets/svgs/interest.svg',
          'Coffee': 'assets/svgs/interest.svg'
        },
        room: 'room_6',
      ),
      UserDataModel(
        id: 7,
        name: 'Rachel Lee',
        age: '23',
        gender: 'Female',
        imageAssetPaths: [
          'https://images.unsplash.com/photo-1531123897727-8f129e1688ce?w=400',
        ],
        city: 'Boston',
        distance: '6 km',
        lookingFor: 'Something casual',
        about: 'Grad student studying psychology. Love learning, podcasts, and meaningful connections.',
        height: "5'3\"",
        religion: 'Atheist',
        pet: 'Dog lover',
        workout: 'Sometimes',
        drinking: 'Socially',
        smoking: 'No',
        languageChips: {'English': 'assets/svgs/language.svg', 'Korean': 'assets/svgs/language.svg'},
        educationChips: {'University': 'assets/svgs/education.svg'},
        interestChips: {
          'Psychology': 'assets/svgs/interest.svg',
          'Podcasts': 'assets/svgs/interest.svg'
        },
        room: 'room_7',
      ),
    ];
  }

  static List<UserMatchModel> getDummyMatches() {
    final users = getDummyUsers().take(3).toList();
    return users.map((user) {
      return UserMatchModel(
        userId: user.id.toString(),
        name: user.name,
        imageAssetPaths: user.imageAssetPaths,
        isOnline: user.id % 2 == 0, // Alternate online status
        userData: user,
      );
    }).toList();
  }
  

  static List<ConversationRowModel> getDummyConversations() {
    final users = getDummyUsers().take(3).toList();
    final messages = [
      'Hey! How are you doing?',
      'Thanks for the match! Would love to chat 😊',
      'Hey there! Nice to meet you!',
    ];
    
    return List.generate(3, (index) {
      final user = users[index];
      final timestamp = DateTime.now().subtract(Duration(hours: index + 1));
      
      return ConversationRowModel(
        name: user.name,
        message: messages[index],
        imagePath: user.imageAssetPaths.isNotEmpty ? user.imageAssetPaths[0] : '',
        msgCount: index == 0 ? 2 : 0,
        isOnline: user.id % 2 == 0,
        timestamp: formatTimestamp(timestamp.toIso8601String()),
        parsedTimestamp: timestamp,
        userData: user,
      );
    });
  }

  static List<ChatMessageModel> getDummyMessages(String userId) {
    final now = DateTime.now();
    return [
      ChatMessageModel(
        messageId: '1',
        messageContent: 'Hey! How are you doing?',
        senderId: userId,
        receiverId: '1',
        messageType: 'sender',
        timestamp: now.subtract(const Duration(minutes: 30)),
        isRead: true,
      ),
      ChatMessageModel(
        messageId: '2',
        messageContent: 'Hi! I\'m doing great, thanks for asking! How about you?',
        senderId: '1',
        receiverId: userId,
        messageType: 'receiver',
        timestamp: now.subtract(const Duration(minutes: 25)),
        isRead: true,
      ),
      ChatMessageModel(
        messageId: '3',
        messageContent: 'I\'m good too! Would you like to grab coffee sometime?',
        senderId: userId,
        receiverId: '1',
        messageType: 'sender',
        timestamp: now.subtract(const Duration(minutes: 20)),
        isRead: true,
      ),
      ChatMessageModel(
        messageId: '4',
        messageContent: 'That sounds great! I\'d love to 😊',
        senderId: '1',
        receiverId: userId,
        messageType: 'receiver',
        timestamp: now.subtract(const Duration(minutes: 15)),
        isRead: false,
      ),
    ];
  }
}

