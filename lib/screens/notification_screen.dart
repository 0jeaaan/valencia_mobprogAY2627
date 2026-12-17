import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:valencia_mobprogay2627/widgets/custom_info.dart';

/// 20 notifications generated from data.
/// Lab 3A: avatarImage is a network URL, an asset path or empty (fallback).
const List<Map<String, String>> notifications = [
  {
    'name': 'Steve Rogers',
    'avatarImage': 'https://api.dicebear.com/9.x/avataaars/png?seed=Steve',
    'post': 'Liked your post',
    'description': '“Welcome to JeanBook!”',
    'date': 'December 18, 2026',
    'likes': '2000',
    'imageUrl': 'https://picsum.photos/seed/jeanbook-detail/800/800',
  },
  {
    'name': 'Tony Stark',
    'avatarImage': 'assets/images/post3.jpg',
    'post': 'Commented',
    'description': 'Nice app, kid.',
  },
  {
    'name': 'Natasha Romanoff',
    'avatarImage': '',
    'post': 'Shared your post',
    'description': 'Morning run challenge',
  },
  {
    'name': 'Bruce Banner',
    'avatarImage': 'https://api.dicebear.com/9.x/avataaars/png?seed=Bruce',
    'post': 'Sent a friend request',
    'description': 'You have 3 mutual friends',
  },
  {
    'name': 'Wanda Maximoff',
    'avatarImage': 'assets/images/post6.jpg',
    'post': 'Reacted ❤️',
    'description': 'to your photo',
  },
  {
    'name': 'Peter Parker',
    'avatarImage': '',
    'post': 'Mentioned you',
    'description': 'in a comment',
  },
  {
    'name': 'Carol Danvers',
    'avatarImage': 'https://api.dicebear.com/9.x/avataaars/png?seed=Carol',
    'post': 'Liked your photo',
    'description': 'Sky on the way home',
  },
  {
    'name': 'Thor Odinson',
    'avatarImage': 'assets/images/post9.jpg',
    'post': 'Commented',
    'description': 'Another!',
  },
  {
    'name': 'Shuri',
    'avatarImage': '',
    'post': 'Tagged you',
    'description': 'in a new prototype post',
  },
  {
    'name': 'T\'Challa',
    'avatarImage': 'https://api.dicebear.com/9.x/avataaars/png?seed=TChalla',
    'post': 'Followed you',
    'description': 'Say hi to your new follower',
  },
  {
    'name': 'Clint Barton',
    'avatarImage': 'assets/images/post1.jpg',
    'post': 'Liked your comment',
    'description': '“See you tomorrow!”',
  },
  {
    'name': 'Sam Wilson',
    'avatarImage': '',
    'post': 'Invited you',
    'description': 'to the group Mobile Prog INF248MWA',
  },
  {
    'name': 'Bucky Barnes',
    'avatarImage': 'https://api.dicebear.com/9.x/avataaars/png?seed=Bucky',
    'post': 'Commented',
    'description': 'Great shot!',
  },
  {
    'name': 'Scott Lang',
    'avatarImage': 'assets/images/post4.jpg',
    'post': 'Shared a memory',
    'description': '1 year ago today',
  },
  {
    'name': 'Hope van Dyne',
    'avatarImage': '',
    'post': 'Reacted 😮',
    'description': 'to your status',
  },
  {
    'name': 'Stephen Strange',
    'avatarImage': 'https://api.dicebear.com/9.x/avataaars/png?seed=Stephen',
    'post': 'Posted in a group',
    'description': 'Study session at 7 PM',
  },
  {
    'name': 'Gamora',
    'avatarImage': 'assets/images/post7.jpg',
    'post': 'Liked your post',
    'description': 'Lab notes',
  },
  {
    'name': 'Peter Quill',
    'avatarImage': '',
    'post': 'Sent you a message',
    'description': 'Check out this playlist',
  },
  {
    'name': 'Rocket',
    'avatarImage': 'https://api.dicebear.com/9.x/avataaars/png?seed=Rocket',
    'post': 'Commented',
    'description': 'I can fix that bug.',
  },
  {
    'name': 'Groot',
    'avatarImage': 'assets/images/post10.jpg',
    'post': 'Reacted 👍',
    'description': 'I am Groot.',
  },
];

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      // ListView.separated adds a Divider between items and scrolls.
      child: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = notifications[index];
          return CustomInfo(
            name: item['name']!,
            post: item['post']!,
            description: item['description']!,
            avatarImage: item['avatarImage'],
            date: item['date'] ?? 'December 2026',
            numOfLikes: int.tryParse(item['likes'] ?? '') ?? 0,
            imageUrl: item['imageUrl'] ?? '',
          );
        },
      ),
    );
  }
}
