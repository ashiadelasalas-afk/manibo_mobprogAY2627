# Lab Activity 1: discussion

To add the image to `newsfeed_card.dart`, I gave the `NewsFeedCard` widget two new properties: `hasImage` (true or false) and `imageAsset` (the path of the picture). In the `build` method, I put the image section inside `if (hasImage)`, so a post only shows an image area when `hasImage` is true. A post with `hasImage: false`, like Cyrus Robles' post, shows no image area at all.

When `hasImage` is true and an `imageAsset` path is given, the card loads the picture with `Image.asset`. If no path is given, or the file can't be loaded, it shows a `Placeholder` instead. This makes the card dynamic, because the same widget works for posts with an image, posts without one, and posts whose image is missing.

For the other enhancements, I used a `CircleAvatar` with the user's initial for the profile picture, and I replaced the `TextButton.icon` buttons with a reusable widget-based button (`InkWell` with an icon and a label) for Like, Comment and Share.
