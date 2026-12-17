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

---

## Lab Activity 3: discussion

**Question:** Discuss how you integrate the widgets to another screen. What are the challenges that you've encountered and how you addressed it.

**Reusing widgets on another screen.** The new `ProfileScreen` is built almost entirely from widgets I already had:
- `PostCard` (formerly `newsfeed_card.dart` / `NewsfeedCard`) is the same card used in the newsfeed. The Posts tab just loops over my own posts and creates a `PostCard` for each one, with the same like/comment/share buttons, avatar and image area (Enhancement 3).
- `CustomInfo` (formerly `notification.dart` / `NotificationWidget`) is the same row layout used for notifications. In the About tab it shows *Works*, *Education*, *Lives in*, *Hobbies* and *App* (Enhancement 4). I added an optional `icon` parameter so the same widget can show an icon instead of a picture.
- `CustomButton` is a new reusable button. Passing `buttonType: 'outlined'` or `'elevated'` changes its style, so Follow and Message are one widget with two looks.
- `CustomText` is still used for every text.

Because these widgets only take data through their constructors, I could import them into another screen and use them without changing their code. Renaming the files to more general names (`post_card`, `custom_info`) also makes it clearer that they're meant to be reused anywhere, not only in the newsfeed or notifications.

**Enhancements**
1. My name, **Jean Paula C. Valencia**, is shown on the profile and as the AppBar title on the Profile tab (`profileName` in `constants.dart`). The newsfeed and notifications now accept an **asset image, a network image, or nothing**: the helper `imageProviderFrom()` returns a `NetworkImage` for values starting with `http`, an `AssetImage` for other paths, and `null` for empty values. When it's empty, `UserAvatar` shows a person icon. Network post images use `Image.network` with a `loadingBuilder` (spinner) and an `errorBuilder` (broken-image placeholder), so a bad link never breaks the layout.
2. Followers and following are my own values (`1.2K` and `348`).
3. The Posts tab reuses `PostCard` for my wall posts.
4. The About tab describes me using `CustomInfo`.
5. The Photos tab uses `GridView.builder` with 3 columns and 15 photos (9 from assets, 6 from the network), with rounded corners and an error fallback.

**Challenges and how I addressed them**
- *Renaming files broke imports.* After renaming `newsfeed_card.dart` → `post_card.dart` and `notification.dart` → `custom_info.dart`, every screen that imported them failed. I updated the imports and class names everywhere, then ran `flutter analyze` until it reported no issues.
- *Asset vs. network images.* `AssetImage` can't load a URL and `NetworkImage` can't load an asset path. Instead of repeating if/else checks in every widget, I put the decision in one helper function (`imageProviderFrom`) and reused it in `PostCard`, `UserAvatar` and `CustomInfo`.
- *Empty values.* An empty string would crash or show a blank circle, so empty or `null` values now fall back to an icon or a placeholder.
- *TabBarView inside a scroll view.* `TabBarView` needs a fixed height inside `SingleChildScrollView`, so it's wrapped in a `SizedBox` with a height. The `GridView` uses `primary: false` so it doesn't fight the outer scroll.
- *AppBar title didn't change after hot reload.* The titles list is created once in the `State`, so hot reload kept the old value. A **hot restart** rebuilt the state and showed my name.

**Screenshots:** before and after the enhancement are in the `SCREENSHOTS/Lab 3A` folder of the submission.

---

## Lab Activity 4: interactive widgets

**What was added**
- `screens/detail_screen.dart`: a detail view of a single post (image, author, date, content, Like / Comment / Share).
- `CustomInfo` is wrapped in an `InkWell`. Tapping a notification pushes a `DetailScreen` with `Navigator.push` and a `MaterialPageRoute`. Items on the profile's About tab use `atProfiles: true`, so they don't navigate.

**Enhancements**
1. **Clickable PostCard.** The whole `PostCard` is wrapped in an `InkWell` (same as the notification). Tapping any post in the newsfeed or on the profile opens its `DetailScreen`, passing its name, content, date, likes, image and avatar.
2. **Notification icon as image.** Each notification shows the sender's picture (asset or network) through `UserAvatar`. When there's no picture it falls back to a **person icon**. The date is shown under the description.
3. **Likes increment on DetailScreen.** `DetailScreen` is now a `StatefulWidget`. The like count is copied into the `State` in `initState()`, and every tap on Like calls `setState(() => _numOfLikes++)`. The thumb icon also changes from outlined to filled after the first like. `DetailScreen` was also updated to load asset or network images, since post images can come from either.

**Screenshots:** before and after the enhancement are in the `SCREENSHOTS/Lab 4A` folder of the submission.
