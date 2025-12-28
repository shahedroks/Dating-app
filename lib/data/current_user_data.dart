import 'package:tutoke_app/models/user_data_model.dart';

// Create the UserData object for the logged-in user named John
UserDataModel currentUserData = UserDataModel(
  id: 1,
  name: 'John Kalisto',
  age: '30',
  gender: 'Male',
  imageAssetPaths: ['assets/images/profile_image.png'],
  city: 'Austin', // Replace with actual location
  distance: '10 km',
  lookingFor: '🤔 Still figuring it out',
  about:
      'A good listener who loves to talk about any random things with anyone. Have any amazing topic to discuss with?',
  height: '150',
  religion: 'Christian',
  pet: 'Cats',
  workout: 'Running',
  drinking: 'Socially',
  smoking: 'Socially',
  languageChips: {
    'English': 'assets/svgs/language.svg',
    'Swahili': 'assets/svgs/language.svg',
  },
  educationChips: {
    'High School': 'assets/svgs/education.svg',
    'Bachelors': 'assets/svgs/education.svg',
  },
  interestChips: {
    'Sports': 'assets/svgs/interest.svg',
    'Music': 'assets/svgs/interest.svg',
  },
);
