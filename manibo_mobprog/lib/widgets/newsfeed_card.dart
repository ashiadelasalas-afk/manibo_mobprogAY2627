import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class NewsFeedCard extends StatelessWidget {
  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.imageAsset,
    this.avatarAsset,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? imageAsset;
  final String? avatarAsset;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(10.w),
      child: Padding(
        padding: EdgeInsets.all(10.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: avatar, name, date, menu
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Avatar(name: userName, asset: avatarAsset, radius: 20.r),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: userName,
                        fontSize: 15.sp,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        children: [
                          CustomText(
                            text: date,
                            fontSize: 12.sp,
                            color: Colors.grey,
                          ),
                          SizedBox(width: 3.w),
                          Icon(Icons.public, color: Colors.grey, size: 15.sp),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz),
              ],
            ),
            SizedBox(height: 5.h),

            // Post content
            CustomText(
              text: postContent,
              fontSize: 12.sp,
              color: Colors.black,
            ),
            SizedBox(height: 5.h),

            // Image area, only shown when hasImage is true
            if (hasImage) _PostImage(asset: imageAsset),
            SizedBox(height: 5.h),

            // Like / Comment / Share
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _ActionButton(
                  icon: Icons.thumb_up,
                  label: numOfLikes.toString(),
                  onTap: () => debugPrint('Liked'),
                ),
                _ActionButton(
                  icon: Icons.comment,
                  label: 'Comment',
                  onTap: () {},
                ),
                _ActionButton(
                  icon: Icons.redo,
                  label: 'Share',
                  onTap: () {},
                ),
              ],
            ),

            // Write a comment
            Row(
              children: [
                _Avatar(name: userName, asset: avatarAsset, radius: 14.r),
                SizedBox(width: 10.w),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.only(left: 10.w),
                    alignment: Alignment.centerLeft,
                    height: 28.h,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: 11.sp,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            CustomText(
              text: 'View comments',
              fontSize: 12.sp,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ],
        ),
      ),
    );
  }
}

// Enhancement 2: avatar for the profile image
class _Avatar extends StatelessWidget {
  const _Avatar({required this.name, required this.radius, this.asset});

  final String name;
  final double radius;
  final String? asset;

  @override
  Widget build(BuildContext context) {
    final hasAsset = asset != null;
    return CircleAvatar(
      radius: radius,
      backgroundColor: FB_LIGHT_PRIMARY,
      backgroundImage: hasAsset ? AssetImage(asset!) : null,
      child: hasAsset
          ? null
          : CustomText(
              text: name.isNotEmpty ? name[0].toUpperCase() : '?',
              fontSize: radius * 0.9,
              color: FB_DARK_PRIMARY,
              fontWeight: FontWeight.bold,
            ),
    );
  }
}

// Enhancement 1: post image with a placeholder fallback
class _PostImage extends StatelessWidget {
  const _PostImage({this.asset});

  final String? asset;

  @override
  Widget build(BuildContext context) {
    final placeholder = SizedBox(
      width: double.infinity,
      height: 200.h,
      child: const Placeholder(),
    );

    if (asset == null) return placeholder;

    return ClipRRect(
      borderRadius: BorderRadius.circular(8.r),
      child: Image.asset(
        asset!,
        width: double.infinity,
        height: 200.h,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => placeholder,
      ),
    );
  }
}

// Enhancement 3: widget-based action button
class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8.r),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: FB_DARK_PRIMARY, size: 20.sp),
            SizedBox(width: 6.w),
            CustomText(
              text: label,
              fontSize: 12.sp,
              color: FB_DARK_PRIMARY,
            ),
          ],
        ),
      ),
    );
  }
}