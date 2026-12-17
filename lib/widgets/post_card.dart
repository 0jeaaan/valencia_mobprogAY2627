import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:valencia_mobprogay2627/constants.dart';
import 'package:valencia_mobprogay2627/screens/detail_screen.dart';
import 'package:valencia_mobprogay2627/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int? numOfLikes;
  final String? imagePath; // Enhancement 1: optional post image (asset path)
  final String? avatarImage; // profile image: asset path or network URL
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes,
    this.imagePath,
    this.avatarImage,
  });

  @override
  Widget build(BuildContext context) {
    final screenUtilSp = ScreenUtil().setSp(10);
    final screenUtilWidth = ScreenUtil().setWidth(10);
    final screenUtilFontUserNameSize = ScreenUtil().setSp(15);
    final screenUtilIconSize = ScreenUtil().setSp(15);

    return Card(
      color: const Color(0xFFFFF5F1),
      margin: EdgeInsets.all(screenUtilSp),
      clipBehavior: Clip.antiAlias,
      // Enhancement 1 (Lab 4A): the whole card opens the DetailScreen,
      // the same way a notification does.
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(
                userName: userName,
                postContent: postContent,
                date: date,
                numOfLikes: numOfLikes ?? 0,
                imageUrl: imagePath ?? '',
                profileImageUrl: avatarImage ?? '',
              ),
            ),
          );
        },
        child: Padding(
          padding: EdgeInsets.all(screenUtilSp),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // Enhancement 2: avatar for the user profile image
                  UserAvatar(
                    imagePath: avatarImage,
                    radius: ScreenUtil().setSp(18),
                  ),
                  SizedBox(width: screenUtilWidth),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: userName,
                        fontSize: screenUtilFontUserNameSize,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CustomText(
                            text: date,
                            fontSize: ScreenUtil().setSp(12),
                            color: Colors.grey,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(3)),
                          Icon(
                            Icons.public,
                            color: Colors.grey,
                            size: screenUtilIconSize,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Icon(Icons.more_horiz),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              // post Content
              CustomText(
                text: postContent,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              // Enhancement 1: the image area is its own widget and is only
              // shown when the post actually has an image.
              PostImage(imagePath: imagePath),

              // Enhancement 3: like / comment / share are reusable widgets
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  PostActionButton(
                    icon: Icons.thumb_up,
                    iconColor: fbPrimary,
                    label: '${numOfLikes ?? 0}',
                    onPressed: () {},
                  ),
                  PostActionButton(
                    icon: Icons.comment,
                    label: 'Comment',
                    onPressed: () {},
                  ),
                  PostActionButton(
                    icon: Icons.redo,
                    label: 'Share',
                    onPressed: () {},
                  ),
                ],
              ),
              Row(
                children: [
                  UserAvatar(radius: ScreenUtil().setSp(14)),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Container(
                    padding: EdgeInsets.fromLTRB(
                      ScreenUtil().setWidth(10),
                      0,
                      0,
                      0,
                    ),
                    alignment: Alignment.centerLeft,
                    height: ScreenUtil().setHeight(25),
                    width: ScreenUtil().setWidth(330),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.all(
                        Radius.circular(ScreenUtil().setSp(10)),
                      ),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              CustomText(
                text: 'View all comments',
                fontSize: ScreenUtil().setSp(12),
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Enhancement 1: image area of a post. Renders nothing when there is no image.
class PostImage extends StatelessWidget {
  final String? imagePath;
  const PostImage({super.key, this.imagePath});

  @override
  Widget build(BuildContext context) {
    if (imagePath == null || imagePath!.isEmpty) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(5)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
        child: isNetworkImage(imagePath!)
            ? Image.network(
                imagePath!,
                width: double.infinity,
                height: ScreenUtil().setHeight(220),
                fit: BoxFit.cover,
                loadingBuilder: (context, child, progress) => progress == null
                    ? child
                    : Container(
                        height: ScreenUtil().setHeight(220),
                        color: Colors.grey[200],
                        alignment: Alignment.center,
                        child: const CircularProgressIndicator(
                          color: fbPrimary,
                        ),
                      ),
                errorBuilder: (context, error, stackTrace) => _fallback(),
              )
            : Image.asset(
                imagePath!,
                width: double.infinity,
                height: ScreenUtil().setHeight(220),
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => _fallback(),
              ),
      ),
    );
  }
}

Widget _fallback() => Container(
  height: ScreenUtil().setHeight(220),
  color: Colors.grey[300],
  alignment: Alignment.center,
  child: const Icon(Icons.broken_image, color: Colors.grey),
);

/// Enhancement 2: circular avatar with a person icon as fallback.
class UserAvatar extends StatelessWidget {
  final String? imagePath;
  final double radius;
  const UserAvatar({super.key, this.imagePath, this.radius = 18});

  @override
  Widget build(BuildContext context) {
    // asset or network image, null when empty -> person icon fallback
    final provider = imageProviderFrom(imagePath);
    final hasImage = provider != null;
    return CircleAvatar(
      radius: radius,
      backgroundColor: fbLightPrimary,
      backgroundImage: provider,
      onBackgroundImageError: hasImage ? (error, stackTrace) {} : null,
      child: hasImage
          ? null
          : Icon(Icons.person, color: Colors.white, size: radius * 1.3),
    );
  }
}

/// Enhancement 3: a reusable icon + label button used for Like, Comment, Share.
class PostActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color iconColor;
  final VoidCallback? onPressed;
  const PostActionButton({
    super.key,
    required this.icon,
    required this.label,
    this.iconColor = fbDarkPrimary,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, color: iconColor, size: ScreenUtil().setSp(18)),
      label: CustomText(
        text: label,
        fontSize: ScreenUtil().setSp(12),
        color: fbDarkPrimary,
      ),
    );
  }
}
