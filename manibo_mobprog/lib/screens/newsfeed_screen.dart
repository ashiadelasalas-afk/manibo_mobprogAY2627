import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

// Every post is just data: likes, date, image or placeholder
class Post {
  const Post({
    required this.userName,
    required this.content,
    required this.date,
    this.likes = 0,
    this.hasImage = false,
    this.imageAsset,
    this.avatarAsset,
  });

  final String userName;
  final String content;
  final String date;
  final int likes;
  final bool hasImage;
  final String? imageAsset;
  final String? avatarAsset;
}

const List<Post> posts = [
  Post(
    userName: 'Jhecee Manibo',
    content: 'Lab Activity 2A done! Notifications and 10 posts are working.',
    date: 'November 29',
    likes: 25,
    hasImage: true,
    imageAsset: 'assets/images/my_photo.jpeg',
    avatarAsset: 'assets/images/pfp.png',
  ),
  Post(
    userName: 'Julia Ulala',
    content: 'LF NU Shirt Merch',
    date: 'October 11',
    likes: 100,
    avatarAsset: 'assets/images/nulogo.png',
  ),
  Post(
    userName: 'Dwight Steven',
    content: "Let's Go Bulldogs!",
    date: 'December 2',
    likes: 200,
    hasImage: true,
    imageAsset: 'assets/images/sample_post.png',
    avatarAsset: 'assets/images/nulogo.png',
  ),
  Post(
    userName: 'Maria Santos',
    content: 'Anyone up for a study group tonight?',
    date: 'November 28',
    likes: 34,
    avatarAsset: 'assets/images/nulogo.png',
  ),
  Post(
    userName: 'Paolo Reyes',
    content: 'Look at this view from the campus!',
    date: 'November 27',
    likes: 87,
    hasImage: true,
    imageAsset: 'assets/images/post.png',
    avatarAsset: 'assets/images/nulogo.png',
  ),
  Post(
    userName: 'Angela Cruz',
    content: 'Midterms week is coming. Good luck everyone!',
    date: 'November 26',
    likes: 152,
    avatarAsset: 'assets/images/nulogo.png',
  ),
  Post(
    userName: 'Miguel Torres',
    content: 'Looking for a new cafe near NU Manila? Check out Atomik Cafe!',
    date: 'November 25',
    likes: 61,
    hasImage: true,
    imageAsset: 'assets/images/cafe.jpg',
    avatarAsset: 'assets/images/nulogo.png',
  ),
  Post(
    userName: 'Bianca Lopez',
    content: 'Used but not Abused clothes!',
    date: 'November 24',
    likes: 48,
    hasImage: true,
    avatarAsset: 'assets/images/bark.png',
    imageAsset: 'assets/images/dress.jpg'
  ),
  Post(
    userName: 'Daniel Garcia',
    content: 'May pasok ba sa dec8?',
    date: 'November 23',
    likes: 5,
    avatarAsset: 'assets/images/bark.png',
  ),
  Post(
    userName: 'Kyla Mendoza',
    content: 'Cute ng pussy sa encantadia(mendiola)',
    date: 'November 22',
    likes: 119,
    hasImage: true,
    imageAsset: 'assets/images/pussy.jpg',
    avatarAsset: 'assets/images/bark.png',
  ),
];

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return NewsFeedCard(
          userName: post.userName,
          postContent: post.content,
          date: post.date,
          numOfLikes: post.likes,
          hasImage: post.hasImage,
          imageAsset: post.imageAsset,
          avatarAsset: post.avatarAsset,
        );
      },
    );
  }
}