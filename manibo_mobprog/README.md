# Lab Activity 1: discussion

For this activity, I had to add an image to the newsfeed card and make it work whether the post has an image or not. First, I put my picture inside the assets/images folder and added assets/images/ in the pubspec.yaml file. I did this because Flutter can't load the image if the folder isn't listed there.

After that, I went to newsfeed_card.dart and added two new properties to the NewsFeedCard widget. The first one is hasImage, which is a bool that is false by default. The second one is imageAsset, which is the path of the picture, like assets/images/sample_post.png. These two are optional, so the older posts that don't have an image still work without changing anything.

To make it dynamic, I placed the image inside an if statement in the Column: if (hasImage) _PostImage(asset: imageAsset). When hasImage is true, the image is shown between the post text and the like, comment, and share buttons. When it's false, the widget is not built at all, so there's no empty space and the buttons just move up under the text. I tested this by changing hasImage to false in newsfeed_screen.dart, and the image area really disappeared.

For the image itself, I made a small widget called _PostImage that uses Image.asset with BoxFit.cover, so the picture fills the width of the card. I also added an errorBuilder. If I forget to pass the imageAsset, or the file name is wrong, it shows a Placeholder (the box with the X) instead of crashing the app.

I also did the other enhancements. For the profile picture, I used a CircleAvatar that shows the first letter of the user's name, or a photo if I pass an avatarAsset. For the Like, Comment, and Share buttons, I made one reusable widget called _ActionButton, which uses an InkWell with an icon and a label, instead of using separate TextButtons.

In the end, one NewsFeedCard can be used for a post with an image, a post without an image, or a post whose image is missing. I only change the values I pass in newsfeed_screen.dart.
