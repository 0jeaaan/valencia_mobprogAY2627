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
