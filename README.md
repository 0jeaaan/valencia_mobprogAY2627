# valencia_mobprogAY2627

Mobile Programming laboratory activities (Flutter) — **Valencia, Jean Paula C.** · **INF248MWA**

Each laboratory activity lives on its own branch:

| Branch | Activity |
| --- | --- |
| `valencia_laboratory_0B` | Lab Activity 0B: Flutter Installation (first app) |
| `valencia_laboratory_1A` | Lab Activity 1A: File Structuring / Design Pattern |
| `valencia_laboratory_2A` | Lab Activity 2A: List Widgets |
| `valencia_laboratory_3A` | Lab Activity 3A: Layout Widgets |
| `valencia_laboratory_4A` | Lab Activity 4A: Interactive Widgets |

---

## Lab Activity 1: discussion

**Question:** Discuss how you integrate the Image to the `newsfeed_card.dart` and make it dynamic whether it has image or not.

In the original snippet the card used a `bool? hasImage` flag and a hard-coded `AssetImage`, so every post with `hasImage: true` showed the same picture. I replaced the flag with an optional `String? imagePath` parameter. Each `NewsfeedCard` in `newsfeed_screen.dart` now passes its own image path, or nothing at all.

The image area is a separate widget, `PostImage` (Enhancement 1). It checks the value first: if `imagePath` is `null` or empty it returns `SizedBox.shrink()`, so a text-only post takes up no extra space. If there is a path, it shows `Image.asset` inside a `ClipRRect` with rounded corners, `BoxFit.cover` and a fixed responsive height from `ScreenUtil`. An `errorBuilder` shows a grey box with a broken-image icon if the file can't be loaded, so a wrong path never crashes the feed. Because the decision is made inside the widget, the card stays simple: it just places `PostImage(imagePath: imagePath)` where the image should go.

The same idea is used for the profile picture (Enhancement 2). `UserAvatar` is a `CircleAvatar` that shows the user's image when an `avatarPath` is given and falls back to a person icon when it isn't.

For Enhancement 3, the Like, Comment and Share buttons were turned into one reusable widget, `PostActionButton` (icon + label + `onPressed`). The Like button shows the number of likes (`numOfLikes ?? 0`, so a missing value shows 0 instead of `null`). All three buttons now look the same and can be reused on other screens.

**Screenshots:** before and after the enhancement are in the `SCREENSHOTS/Lab 1A` folder of the submission.

---

## Lab Activity 2: discussion

**Question:** Discuss how you manage to do the posts and the notification efficiently. Also, how you've accomplished the enhancement, the challenges, and how you addressed them.

**Posts and notifications.** In Lab 1 every post was a hand-written `NewsfeedCard` inside a `ListView(children: [...])`. Adding 10 posts and 20 notifications that way would mean copying the same widget many times. Instead I moved the content into data lists: `posts` in `newsfeed_screen.dart` and `notifications` in `notification_screen.dart`. Each entry holds only what changes (name, content, date, likes, optional image). The screens use `ListView.builder` (posts) and `ListView.separated` (notifications with a `Divider` between items), so one widget definition is reused for every item. Flutter also only builds the rows that are on screen, which keeps scrolling smooth. To add a post or notification now, I just add one more map to the list.

**Enhancements**
1. **Dynamic posts.** Every post has its own `numOfLikes` and `date`. `imagePath` is optional: posts with a path show the placeholder image and posts without one show text only (the `PostImage` widget from Lab 1 handles this).
2. **Dynamic AppBar title.** `HomeScreen` keeps a `_titles` list (`JeanBook`, `Notifications`, `Profile`). The title is `_titles[_selectedIndex]`, so it changes when a tab is tapped or the page is swiped.
3. **More BottomNavigationBarItems.** Added a **Profile** item and a matching page in the `PageView`.
4. **App name.** The app is now **JeanBook**. The name is a constant (`appName`) in `constants.dart` and is used for both `MaterialApp.title` and the AppBar.
5. **Color palette.** `constants.dart` now uses the purple/rose palette (#150016, #29104A, #522C5D, #845162, #E3B6B1, #FFE3D8). The AppBar and bottom bar use the dark purple, and cards use a soft peach.

**Challenges and how I addressed them**
- *The original notification screen used a `Column`.* With 20 items it overflowed the screen (yellow/black overflow stripes). I changed it to a scrollable `ListView.separated`.
- *The AppBar title had to stay in sync with both tapping and swiping.* Both `onTap` and `onPageChanged` update the same `_selectedIndex` with `setState`, so the title, the highlighted icon and the page always match.
- *Readability with the new colors.* Blue text on a dark purple bar was hard to read, so I used the light rose/peach colors for text and selected icons on dark backgrounds.

**Screenshots:** before and after the enhancement are in the `SCREENSHOTS/Lab 2A` folder of the submission.
