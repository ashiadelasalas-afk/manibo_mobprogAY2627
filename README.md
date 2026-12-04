# manibo_mobprog

A new Flutter project.

## Lab Activity 2: Discussion

To handle the posts and notifications, I kept the data and the design separate. I put the 10 posts and 20 notifications in a list in one data file, so adding more never meant touching the widgets. The screens show them with `ListView.builder` and `ListView.separated`, which only build what's visible, and each item uses one reusable widget (`NewsfeedCard` and `Notification`). That way, whenever I changed the design, I only had to edit it in one place.

The enhancements followed the same idea. Each post has its own details, a date, and a `hasPlaceholder` flag, so one card can show posts with or without an image. The AppBar title changes with the selected tab, I added more items to the bottom navigation bar, renamed the app to BullHub, and moved all my colors into `constants.dart`. I also added a profile screen as an extra.

I did hit a few problems. Flutter already has a `Notification` class, which clashed with mine, so I imported my file with `as notif`. Long notification text caused an overflow error, which I fixed by wrapping the text in `Expanded`. After adding more navigation items, the labels and colors disappeared until I set the bar type to `fixed`.

Overall, I learned that keeping data, widgets and constants separate makes an app much easier to change.