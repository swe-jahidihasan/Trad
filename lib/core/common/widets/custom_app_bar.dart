import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_image.dart';
import 'package:trade_app/core/constants/app_assets.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    this.appBarHeight = 90,
    this.appBarWidth,
    this.appBarContent,
    this.iconData, required this.onTap,
  });

  final double appBarHeight;
  final double? appBarWidth;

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
        decoration: BoxDecoration(),
        child: GestureDetector(
          onTap: onTap,
          child: Row(
            children: [
              CustomImage(
                imageSrc: AppAssets.cLogo,
                imageType: ImageType.svg,
              ),
              USizes.spaceBtwItemsS.horizontalSpace,
              CustomImage(imageSrc: AppAssets.arrowLeftAlt, size: 25),
              USizes.spaceBtwItemsS.horizontalSpace,
              if (appBarContent != null)
                Expanded(
                  child: Text(
                    appBarContent!,
                    style: context.tt.titleLarge,
                    overflow:
                        TextOverflow.ellipsis,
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
