import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_image.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/constants/app_assets.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';

class LockMembershipCard extends StatelessWidget {
  const LockMembershipCard({
    super.key, required this.title,
  });

  final String title;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 170.h,
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: USizes.md.w,
        vertical: USizes.md.h,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: UColors.black400,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomImage(
            imageSrc: AppAssets.lock,
            size: 40.h,
            imageColor: UColors.white,
          ),
          CustomText(
            text:
            "Your are just 3150 points away form \nupgrading to $title member status!",
            style: context.tt.bodyLarge?.copyWith(
              color: UColors.white,
            ),
          ),
        ],
      ),
    );
  }
}
