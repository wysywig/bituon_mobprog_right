import 'package:material_ui/material_ui.dart';
import '../constants.dart';
import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 16),
      itemCount: allPosts.length,
      itemBuilder: (context, index) {
        final post = allPosts[index];

        return NewsFeedCard(
          userName: post.userName,
          postContent: post.postContent,
          date: post.date,
          numOfLikes: post.numOfLikes,
          hasImage: post.imagePath != null,
          avatarImage: post.avatarImage,
        );
      },
    );
  }
}

class NewsFeedCard extends StatelessWidget {
  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes,
    this.hasImage,
    this.avatarImage,
  });

  final String userName;
  final String postContent;
  final String date;
  final int? numOfLikes;
  final bool? hasImage;
  final String? avatarImage;

  @override
  Widget build(BuildContext context) {
    return PostCard(
      userName: userName,
      postContent: postContent,
      date: date,
      noOfLikes: numOfLikes ?? 0,
      avatarImage: avatarImage ?? profileImagePath,
      imagePath: hasImage == true ? coverImagePath : null,
    );
  }
}
