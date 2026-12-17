import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:valencia_mobprogay2627/widgets/notification.dart';

/// 20 notifications generated from data.
const List<Map<String, String>> notifications = [
  {
    'name': 'Steve Rogers',
    'post': 'Liked your post',
    'description': '“Welcome to JeanBook!”',
  },
  {'name': 'Tony Stark', 'post': 'Commented', 'description': 'Nice app, kid.'},
  {
    'name': 'Natasha Romanoff',
    'post': 'Shared your post',
    'description': 'Morning run challenge',
  },
  {
    'name': 'Bruce Banner',
    'post': 'Sent a friend request',
    'description': 'You have 3 mutual friends',
  },
  {
    'name': 'Wanda Maximoff',
    'post': 'Reacted ❤️',
    'description': 'to your photo',
  },
  {
    'name': 'Peter Parker',
    'post': 'Mentioned you',
    'description': 'in a comment',
  },
  {
    'name': 'Carol Danvers',
    'post': 'Liked your photo',
    'description': 'Sky on the way home',
  },
  {'name': 'Thor Odinson', 'post': 'Commented', 'description': 'Another!'},
  {
    'name': 'Shuri',
    'post': 'Tagged you',
    'description': 'in a new prototype post',
  },
  {
    'name': 'T\'Challa',
    'post': 'Followed you',
    'description': 'Say hi to your new follower',
  },
  {
    'name': 'Clint Barton',
    'post': 'Liked your comment',
    'description': '“See you tomorrow!”',
  },
  {
    'name': 'Sam Wilson',
    'post': 'Invited you',
    'description': 'to the group Mobile Prog INF248MWA',
  },
  {'name': 'Bucky Barnes', 'post': 'Commented', 'description': 'Great shot!'},
  {
    'name': 'Scott Lang',
    'post': 'Shared a memory',
    'description': '1 year ago today',
  },
  {
    'name': 'Hope van Dyne',
    'post': 'Reacted 😮',
    'description': 'to your status',
  },
  {
    'name': 'Stephen Strange',
    'post': 'Posted in a group',
    'description': 'Study session at 7 PM',
  },
  {'name': 'Gamora', 'post': 'Liked your post', 'description': 'Lab notes'},
  {
    'name': 'Peter Quill',
    'post': 'Sent you a message',
    'description': 'Check out this playlist',
  },
  {'name': 'Rocket', 'post': 'Commented', 'description': 'I can fix that bug.'},
  {'name': 'Groot', 'post': 'Reacted 👍', 'description': 'I am Groot.'},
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
          return NotificationWidget(
            name: item['name']!,
            post: item['post']!,
            description: item['description']!,
          );
        },
      ),
    );
  }
}
