import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:valencia_mobprogay2627/constants.dart';
import 'package:valencia_mobprogay2627/widgets/custom_button.dart';
import 'package:valencia_mobprogay2627/widgets/custom_info.dart';
import 'package:valencia_mobprogay2627/widgets/custom_text.dart';
import 'package:valencia_mobprogay2627/widgets/post_card.dart';

// Enhancement 2: own number of followers and following
const String followers = '1.2K';
const String following = '348';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      image: const DecorationImage(
                        image: AssetImage('assets/images/cover.jpg'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: ScreenUtil().setWidth(50),
                          backgroundColor: Colors.white,
                          backgroundImage: const AssetImage(
                            'assets/images/profile.jpg',
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: profileName,
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomText(
                          text: followers,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: following,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(
                          buttonName: "Follow",
                          buttonType: 'elevated',
                          fontColor: fbTextColorWhite,
                          onPressed: () {
                            // Handle follow button press
                          },
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: "Message",
                          onPressed: () {
                            // Handle message button press
                          },
                          buttonType: 'outlined',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: fbDarkPrimary,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: ScreenUtil().setHeight(2000),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Enhancement 3: reuse PostCard (formerly NewsfeedCard) for wall posts
  Widget _posts() {
    const myPosts = [
      {
        'content': 'Welcome to JeanBook! My very own social media app. 💜',
        'date': 'Just now',
        'likes': 128,
        'image': 'assets/images/post2.jpg',
      },
      {
        'content': 'Back to Mobile Programming — building Flutter apps again!',
        'date': 'Yesterday at 8:15 PM',
        'likes': 76,
        'image': 'https://picsum.photos/seed/jean-flutter/800/600',
      },
      {
        'content': 'Internship days: learn, build, repeat. ✨',
        'date': 'December 10, 2026',
        'likes': 54,
        'image': '',
      },
    ];
    return Column(
      children: [
        for (final post in myPosts)
          PostCard(
            userName: profileName,
            postContent: post['content'] as String,
            date: post['date'] as String,
            numOfLikes: post['likes'] as int,
            imagePath: post['image'] as String,
            avatarImage: 'assets/images/profile.jpg',
          ),
      ],
    );
  }

  // Enhancement 4: About tab about me
  Widget _about() {
    return const Column(
      children: [
        CustomInfo(
          name: 'Works',
          post: 'Intern',
          description: 'Currently doing my internship (OJT)',
          atProfiles: true,
          icon: Icons.work,
        ),
        CustomInfo(
          name: 'Education',
          post: 'Mobile Programming student',
          description: 'Section INF248MWA',
          atProfiles: true,
          icon: Icons.school,
        ),
        CustomInfo(
          name: 'Lives in',
          post: 'Philippines',
          description: 'From the Philippines 🇵🇭',
          atProfiles: true,
          icon: Icons.home,
        ),
        CustomInfo(
          name: 'Hobbies',
          post: 'Building apps with Flutter',
          description: 'Design, coding and learning new things',
          atProfiles: true,
          icon: Icons.favorite,
        ),
        CustomInfo(
          name: 'App',
          post: 'Creator of JeanBook',
          description: 'My own social media app for this course',
          atProfiles: true,
          icon: Icons.phone_iphone,
        ),
      ],
    );
  }

  // Enhancement 5: Photos tab using GridView (asset + network images)
  Widget _photos() {
    final photos = <String>[
      for (var i = 1; i <= 9; i++) 'assets/images/post$i.jpg',
      for (var i = 1; i <= 6; i++)
        'https://picsum.photos/seed/jeanphoto$i/300/300',
    ];
    return GridView.builder(
      primary: false,
      padding: const EdgeInsets.all(12),
      itemCount: photos.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 6,
        mainAxisSpacing: 6,
      ),
      itemBuilder: (context, index) {
        final photo = photos[index];
        Widget fallback(BuildContext c, Object e, StackTrace? s) => Container(
          color: fbLightPrimary,
          child: const Icon(Icons.broken_image, color: fbPrimary),
        );
        return ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: isNetworkImage(photo)
              ? Image.network(photo, fit: BoxFit.cover, errorBuilder: fallback)
              : Image.asset(photo, fit: BoxFit.cover, errorBuilder: fallback),
        );
      },
    );
  }
}
