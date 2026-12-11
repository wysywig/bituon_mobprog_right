import 'package:material_ui/material_ui.dart';
import '../constants.dart';
import 'detail_screen.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 16),
      itemCount: allPosts.length,
      itemBuilder: (context, index) {
        final post = allPosts[index];

        return NotificationWidget(
          postData: post,
        );
      },
    );
  }
}

class NotificationWidget extends StatelessWidget {
  final PostData postData;

  const NotificationWidget({
    super.key,
    required this.postData,
  });

  void _openPost(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          userName: postData.userName,
          postContent: postData.postContent,
          date: postData.date,
          numOfLikes: postData.numOfLikes,
          imageUrl: postData.imagePath ?? '',
          profileImageUrl: postData.avatarImage,
          imageIsAsset: true,
          profileImageIsAsset: true,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _openPost(context),
      child: Container(
        padding: const EdgeInsets.all(15),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 23,
              backgroundColor: Colors.grey.shade200,
              backgroundImage: postData.avatarImage.isNotEmpty
                  ? AssetImage(postData.avatarImage)
                  : null,
              child: postData.avatarImage.isEmpty
                  ? const Icon(Icons.person)
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    postData.userName,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'Posted ${postData.date}',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(postData.postContent),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.favorite_border,
                        size: 16,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        '${postData.numOfLikes} likes',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}
