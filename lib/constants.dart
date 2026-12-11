import 'package:material_ui/material_ui.dart';

// Colors from the light profile reference.
const Color primaryColor = Color(0xFF202124);
const Color secondaryColor = Color(0xFF45464A);
const Color accentColor = Color(0xFF1877F2);
const Color highlightColor = Color(0xFFE7F0FF);
const Color lightColor = Color(0xFFF5F4F8);
const Color backgroundColor = Colors.white;
const Color mutedColor = Color(0xFF73767B);
const Color dividerColor = Color(0xFFE4E6EB);

// Change these values to personalize the profile.
const String profileName = 'Zhairelle P. Bituon';
const String profileImagePath = 'assets/images/profile.jpg';
const String coverImagePath = 'assets/images/iron_man.jpg';

class PostData {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String avatarImage;
  final String? imagePath;

  const PostData({
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.avatarImage,
    this.imagePath,
  });
}

const List<PostData> allPosts = [
  PostData(
    userName: 'Steve Rogers',
    postContent: 'I can do this all day! #AvengersAssemble',
    date: '2 hours ago',
    numOfLikes: 10,
    avatarImage: profileImagePath,
  ),
  PostData(
    userName: 'Tony Stark',
    postContent: 'I am Iron Man. #GeniusBillionairePlayboyPhilanthropist',
    date: 'December 1, 2023',
    numOfLikes: 3000,
    avatarImage: profileImagePath,
    imagePath: coverImagePath,
  ),
  PostData(
    userName: 'Peter Parker',
    postContent: 'Finished my Flutter laboratory activity today.',
    date: '1 day ago',
    numOfLikes: 550,
    avatarImage: profileImagePath,
  ),
  PostData(
    userName: 'Thor',
    postContent: 'Bring me Thanos!',
    date: '3 days ago',
    numOfLikes: 1200,
    avatarImage: profileImagePath,
    imagePath: coverImagePath,
  ),
  PostData(
    userName: 'Bruce Banner',
    postContent: 'Sometimes angry, always green.',
    date: '4 days ago',
    numOfLikes: 850,
    avatarImage: profileImagePath,
  ),
  PostData(
    userName: 'Natasha Romanoff',
    postContent: 'Mission accomplished successfully.',
    date: '5 days ago',
    numOfLikes: 920,
    avatarImage: profileImagePath,
    imagePath: coverImagePath,
  ),
  PostData(
    userName: 'Clint Barton',
    postContent: 'Never miss the target.',
    date: '1 week ago',
    numOfLikes: 400,
    avatarImage: profileImagePath,
  ),
  PostData(
    userName: 'Doctor Strange',
    postContent: 'Protecting reality one timeline at a time.',
    date: '1 week ago',
    numOfLikes: 1450,
    avatarImage: profileImagePath,
    imagePath: coverImagePath,
  ),
  PostData(
    userName: 'Wanda Maximoff',
    postContent: 'Chaos magic is beautiful.',
    date: '2 weeks ago',
    numOfLikes: 1750,
    avatarImage: profileImagePath,
    imagePath: coverImagePath,
  ),
  PostData(
    userName: 'Black Panther',
    postContent: 'Wakanda Forever!',
    date: '3 weeks ago',
    numOfLikes: 2200,
    avatarImage: profileImagePath,
    imagePath: coverImagePath,
  ),
];
