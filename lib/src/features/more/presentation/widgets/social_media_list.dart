import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../../../../config/res/color_manager.dart';
import '../../data/models/social_media_model.dart';

class SocialMediaList extends StatelessWidget {
  final List<SocialMediaModel> socialMediaList;

  const SocialMediaList({
    super.key,
    required this.socialMediaList,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: socialMediaList.length,
        separatorBuilder: (context, index) => SizedBox(width: 10.w),
        itemBuilder: (context, index) {
          final social = socialMediaList[index];
          return GestureDetector(
            onTap: () => _launchUrl(social.url),
            child: Container(
              width: 50.w,
              height: 50.h,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Image.network(
                  'https://${social.img}',
                  width: 24.w,
                  height: 24.h,
                  errorBuilder: (context, error, stackTrace) => Icon(
                    Icons.link,
                    size: 24.w,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _launchUrl(String url) async {
    if (await canLaunchUrlString(url)) {
      await launchUrlString(
        url,
        mode: LaunchMode.externalApplication,
      );
    }
  }
}
