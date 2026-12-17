import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:valencia_mobprogay2627/constants.dart';
import 'package:valencia_mobprogay2627/screens/detail_screen.dart';
import 'package:valencia_mobprogay2627/widgets/custom_text.dart';
import 'package:valencia_mobprogay2627/widgets/post_card.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage,
    this.icon,
    this.date = '',
    this.numOfLikes = 0,
    this.atProfiles = false,
    this.imageUrl = '',
  });

  final String name;
  final String post;
  final String description;
  final String? avatarImage; // asset path or network URL
  final IconData? icon; // optional icon instead of a picture
  final String date;
  final int numOfLikes;
  final bool atProfiles;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: InkWell(
        onTap: () {
          (atProfiles)
              ? debugPrint('Navigating to profile of $name')
              : Navigator.push(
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
          children: [
            icon != null
                ? CircleAvatar(
                    radius: ScreenUtil().setSp(20),
                    backgroundColor: fbTextColorWhite,
                    child: Icon(icon, color: fbPrimary),
                  )
                : UserAvatar(
                    imagePath: avatarImage,
                    radius: ScreenUtil().setSp(20),
                  ),
            SizedBox(width: ScreenUtil().setSp(10)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: ScreenUtil().setSp(20),
                    color: Colors.black,
                    fontWeight: FontWeight.w800,
                  ),
                  CustomText(
                    text: 'Posted: $post',
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.black,
                  ),
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.black,
                    fontStyle: FontStyle.italic,
                  ),
                  if (date.isNotEmpty)
                    CustomText(
                      text: date,
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey,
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
