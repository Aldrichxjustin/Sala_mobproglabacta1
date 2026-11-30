import 'package:material_ui/material_ui.dart';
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
    this.numOfComments = 0,
    this.hasImage = false,
    this.imageUrl,
    this.imageAsset,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final int numOfComments;
  final bool hasImage;
  final String? imageUrl;
  final String? imageAsset;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(10.w),
      elevation: 1,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 22.r,
                  backgroundColor: fbLightPrimary,
                  child: Text(
                    userName.isEmpty ? '?' : userName[0].toUpperCase(),
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18.sp,
                    ),
                  ),
                ),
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
                          SizedBox(width: 5.w),
                          Icon(Icons.public, size: 14.sp, color: Colors.grey),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'More options',
                  onPressed: () {},
                  icon: const Icon(Icons.more_horiz),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            CustomText(text: postContent, fontSize: 14.sp, color: Colors.black),
            if (hasImage) ...[
              SizedBox(height: 12.h),
              _PostImage(imageUrl: imageUrl, imageAsset: imageAsset),
            ],
            SizedBox(height: 10.h),
            Row(
              children: [
                Icon(Icons.thumb_up, size: 18.sp, color: fbDarkPrimary),
                SizedBox(width: 6.w),
                CustomText(
                  text: '$numOfLikes',
                  fontSize: 13.sp,
                  color: fbDarkPrimary,
                ),
                const Spacer(),
                CustomText(
                  text: '$numOfComments comments',
                  fontSize: 12.sp,
                  color: Colors.grey.shade700,
                ),
              ],
            ),
            Divider(height: 18.h),
            Row(
              children: [
                Expanded(
                  child: _PostActionButton(
                    icon: Icons.thumb_up_outlined,
                    label: 'Like',
                    onPressed: () {},
                  ),
                ),
                Expanded(
                  child: _PostActionButton(
                    icon: Icons.mode_comment_outlined,
                    label: 'Comment',
                    onPressed: () {},
                  ),
                ),
                Expanded(
                  child: _PostActionButton(
                    icon: Icons.share_outlined,
                    label: 'Share',
                    onPressed: () {},
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Row(
              children: [
                CircleAvatar(
                  radius: 16.r,
                  backgroundColor: Colors.grey.shade300,
                  child: Icon(Icons.person, size: 18.sp, color: Colors.white),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 9.h,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: 12.sp,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            CustomText(
              text: 'View comments',
              fontSize: 13.sp,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ],
        ),
      ),
    );
  }
}

class _PostImage extends StatelessWidget {
  const _PostImage({this.imageUrl, this.imageAsset});

  final String? imageUrl;
  final String? imageAsset;

  @override
  Widget build(BuildContext context) {
    final asset = imageAsset?.trim();
    final url = imageUrl?.trim();
    if ((asset == null || asset.isEmpty) && (url == null || url.isEmpty)) {
      return const _ImagePlaceholder();
    }

    final image = asset != null && asset.isNotEmpty
        ? Image.asset(
            asset,
            width: double.infinity,
            height: 250.h,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                const _ImagePlaceholder(),
          )
        : Image.network(
            url!,
            width: double.infinity,
            height: 250.h,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                const _ImagePlaceholder(),
          );

    return ClipRRect(
      borderRadius: BorderRadius.circular(8.r),
      child: image,
    );
  }
}

class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 250.h,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        border: Border.all(color: Colors.blueGrey.shade300, width: 1.5),
      ),
      child: Icon(
        Icons.image_outlined,
        size: 48.sp,
        color: Colors.blueGrey.shade300,
      ),
    );
  }
}

class _PostActionButton extends StatelessWidget {
  const _PostActionButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 17.sp, color: fbDarkPrimary),
      label: CustomText(
        text: label,
        fontSize: 11.sp,
        color: fbDarkPrimary,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      style: TextButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 8.h),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }
}
