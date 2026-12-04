import 'package:flutter/material.dart';
import '../widgets/notification.dart' as notif;

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<Map<String, String>> _notifications = [
    {'name': 'Cyrus Robles', 'post': 'Kamusta', 'description': 'liked your post'},
    {'name': 'Roben Juanatas', 'post': "Let's Go Bulldogs!", 'description': 'commented on your post'},
    {'name': 'Maria Santos', 'post': 'Study group tonight', 'description': 'shared your post'},
    {'name': 'Paolo Reyes', 'post': 'Campus view', 'description': 'liked your post'},
    {'name': 'Angela Cruz', 'post': 'Finals week', 'description': 'commented on your post'},
    {'name': 'Miguel Torres', 'post': 'New coffee shop', 'description': 'liked your post'},
    {'name': 'Bianca Lopez', 'post': 'Mobile Programming notes', 'description': 'shared your post'},
    {'name': 'Daniel Garcia', 'post': 'Game later', 'description': 'liked your post'},
    {'name': 'Kyla Mendoza', 'post': 'Happy birthday', 'description': 'commented on your post'},
    {'name': 'Cyrus Robles', 'post': 'Lab Activity 1A', 'description': 'liked your post'},
    {'name': 'Roben Juanatas', 'post': 'Lab Activity 1A', 'description': 'shared your post'},
    {'name': 'Maria Santos', 'post': 'Lab Activity 2A', 'description': 'liked your post'},
    {'name': 'Paolo Reyes', 'post': 'Lab Activity 2A', 'description': 'commented on your post'},
    {'name': 'Angela Cruz', 'post': 'Lab Activity 2A', 'description': 'liked your post'},
    {'name': 'Miguel Torres', 'post': 'Profile photo', 'description': 'liked your photo'},
    {'name': 'Bianca Lopez', 'post': 'Profile photo', 'description': 'commented on your photo'},
    {'name': 'Daniel Garcia', 'post': 'Profile photo', 'description': 'liked your photo'},
    {'name': 'Kyla Mendoza', 'post': 'Lab Activity 1A', 'description': 'shared your post'},
    {'name': 'Cyrus Robles', 'post': 'Lab Activity 2A', 'description': 'commented on your post'},
    {'name': 'Roben Juanatas', 'post': 'Lab Activity 2A', 'description': 'liked your post'},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return notif.Notification(
            name: item['name']!,
            post: item['post']!,
            description: item['description']!,
          );
        },
      ),
    );
  }
}