import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsFeedCard(
          userName: 'Cyrus Robles',
          postContent: 'Kamusta',
          numOfLikes: 100,
          date: 'October 11',
        ),
        NewsFeedCard(
          userName: 'Roben Juanatas',
          postContent: "Let's Go Bulldogs!",
          numOfLikes: 200,
          hasImage: true,
          imageAsset: 'assets/images/sample_post.png',
          date: 'December 2',
        ),
        NewsFeedCard(
          userName: 'Jhecee Manibo',
          postContent: 'Lab Activity 1A done!',
          numOfLikes: 25,
          hasImage: true,
          imageAsset: 'assets/images/my_photo.jpeg',
          avatarAsset: 'assets/images/pfp.png',
          date: 'November 27',
        ),
      ],
    );
  }
}