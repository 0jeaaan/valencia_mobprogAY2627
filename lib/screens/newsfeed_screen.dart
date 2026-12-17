import 'package:valencia_mobprogay2627/widgets/post_card.dart';
import 'package:flutter/material.dart';

/// Lab 3A Enhancement 1: avatarImage / imagePath can be an asset path,
/// a network URL, or empty (fallback is shown).
/// Lab 2A Enhancement 1: the posts are data, not hard-coded widgets.
/// Every post has its own number of likes, its own date, and an image
/// path that may be null (no placeholder) or set (with placeholder image).
const List<Map<String, dynamic>> posts = [
  {
    'userName': 'Jean Paula Valencia',
    'avatarImage': 'assets/images/profile.jpg',
    'postContent': 'Welcome to JeanBook! My very own social media app. 💜',
    'date': 'Just now',
    'numOfLikes': 128,
    'imagePath': 'assets/images/post2.jpg',
  },
  {
    'userName': 'Steve Rogers',
    'avatarImage': '',
    'postContent': 'I can do this all day! #AvengersAssemble',
    'date': '2 hours ago',
    'numOfLikes': 10,
  },
  {
    'userName': 'Tony Stark',
    'avatarImage': 'https://api.dicebear.com/9.x/avataaars/png?seed=Tony',
    'postContent': 'I am Iron Man. #GeniusBillionairePlayboyPhilanthropist',
    'date': 'December 1, 2023',
    'numOfLikes': 3000,
    'imagePath': 'assets/images/post1.jpg',
  },
  {
    'userName': 'Natasha Romanoff',
    'avatarImage': 'https://api.dicebear.com/9.x/avataaars/png?seed=Natasha',
    'postContent': 'Morning run done before sunrise. Who is joining tomorrow?',
    'date': 'December 17, 2026',
    'numOfLikes': 452,
    'imagePath': 'assets/images/post3.jpg',
  },
  {
    'userName': 'Bruce Banner',
    'postContent': 'Lab notes: stay calm, drink water, take breaks.',
    'date': 'December 16, 2026',
    'numOfLikes': 87,
  },
  {
    'userName': 'Wanda Maximoff',
    'avatarImage': 'https://api.dicebear.com/9.x/avataaars/png?seed=Wanda',
    'postContent': 'Found a quiet spot to read today. #WeekendVibes',
    'date': 'December 15, 2026',
    'numOfLikes': 980,
    'imagePath': 'https://picsum.photos/seed/jeanbook-wanda/800/600',
  },
  {
    'userName': 'Peter Parker',
    'avatarImage': 'assets/images/post7.jpg',
    'postContent': 'Finally passed my Mobile Programming lab! 🕸️',
    'date': 'December 14, 2026',
    'numOfLikes': 1500,
  },
  {
    'userName': 'Carol Danvers',
    'postContent': 'Sky looked amazing on the way home.',
    'date': 'December 12, 2026',
    'numOfLikes': 640,
    'imagePath': 'assets/images/post5.jpg',
  },
  {
    'userName': 'Thor Odinson',
    'postContent': 'Another!  #CoffeeTime',
    'date': 'December 10, 2026',
    'numOfLikes': 2210,
  },
  {
    'userName': 'Shuri',
    'avatarImage': 'https://api.dicebear.com/9.x/avataaars/png?seed=Shuri',
    'postContent': 'New project prototype is finally working. Wakanda forever!',
    'date': 'December 8, 2026',
    'numOfLikes': 3999,
    'imagePath': 'https://picsum.photos/seed/jeanbook-shuri/800/600',
  },
];

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ListView.builder only builds the cards that are visible on screen.
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return PostCard(
          userName: post['userName'],
          postContent: post['postContent'],
          date: post['date'],
          numOfLikes: post['numOfLikes'],
          imagePath: post['imagePath'],
          avatarImage: post['avatarImage'],
        );
      },
    );
  }
}
