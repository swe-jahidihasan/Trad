import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_image.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/constants/app_assets.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';

class CustomHelpAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomHelpAppBar({
    super.key,
    this.appBarHeight = 220,
    this.appBarWidth,
    this.appBarBgColor = Colors.white,
    this.appBarContent,
    this.iconData,
    required this.onTap,
  });

  final double appBarHeight;
  final double? appBarWidth;
  final Color appBarBgColor;
  final String? appBarContent;
  final IconData? iconData;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: preferredSize,
      child: Container(
        height: appBarHeight,
        width: appBarWidth,
        alignment: Alignment.bottomLeft,
        padding: EdgeInsets.symmetric(
          horizontal: USizes.md.w,
          vertical: USizes.xs.h,
        ),
        decoration: BoxDecoration(color: appBarBgColor),
        child: GestureDetector(
          onTap: onTap,
          child: Column(
            children: [
              USizes.spaceBtwSections.verticalSpace,
              Row(
                children: [
                  CustomImage(
                    imageSrc: AppAssets.cLogo,
                    imageType: ImageType.svg,
                    imageColor: UColors.white,
                  ),
                  USizes.spaceBtwItemsS.horizontalSpace,
                  CustomImage(
                    imageSrc: AppAssets.arrowLeftAlt,
                    size: 25,
                    imageColor: UColors.white,
                  ),
                  USizes.spaceBtwItemsS.horizontalSpace,
                  if (appBarContent != null)
                    Expanded(
                      child: Text(
                        appBarContent!,
                        style: context.tt.titleLarge?.copyWith(
                          color: UColors.white,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
              ),
              USizes.defaultSpace.verticalSpace,

              CustomText(
                text: AppStrings.howCanWeHelpYou,
                style: context.tt.titleLarge?.copyWith(color: UColors.white),
              ),
              USizes.spaceBtwItems.verticalSpace,
              Padding(
                padding: EdgeInsets.symmetric(horizontal: USizes.md.w),
                child: TextField(
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: UColors.white,
                    prefixIcon: Icon(
                      Icons.search,
                      size: 24,
                      color: UColors.gray800,
                    ),
                    hintText: AppStrings.searchYourQuestionHere,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size(appBarWidth ?? double.infinity, appBarHeight);
}
