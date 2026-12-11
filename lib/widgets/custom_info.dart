import 'package:material_ui/material_ui.dart';
import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.icon = Icons.person,
    this.avatarImage,
    this.date = '',
    this.numOfLikes = 0,
    this.atProfiles = false,
    this.imageUrl = '',
  });

  final String name;
  final String post;
  final String description;
  final IconData icon;

  final String? avatarImage;
  final String date;
  final int numOfLikes;
  final bool atProfiles;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: InkWell(
        onTap: () {
          if (atProfiles) return;

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(
                userName: name,
                postContent: post,
                date: date,
                numOfLikes: numOfLikes,
                imageUrl: imageUrl,
                profileImageUrl: avatarImage ?? '',
              ),
            ),
          );
        },
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 25,
              backgroundColor: mutedColor,
              backgroundImage:
                  avatarImage != null && avatarImage!.isNotEmpty
                      ? NetworkImage(avatarImage!)
                      : null,
              child: avatarImage == null || avatarImage!.isEmpty
                  ? Icon(icon, color: primaryColor)
                  : null,
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: 15,
                    color: primaryColor,
                    fontWeight: FontWeight.w700,
                  ),

                  const SizedBox(height: 4),

                  Text('Posted: $post'),

                  const SizedBox(height: 4),

                  Text(
                    description,
                    style: const TextStyle(color: mutedColor),
                  ),
                ],
              ),
            ),

            const Icon(
              Icons.more_horiz,
              color: mutedColor,
            ),
          ],
        ),
      ),
    );
  }
}
