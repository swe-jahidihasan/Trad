import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_image.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/extensions/context_extension.dart';

class CustomProfileListTile extends StatelessWidget {
  const CustomProfileListTile({
    super.key,
    required this.onTap,
    required this.icon,
    required this.title,
  });

  final VoidCallback onTap;
  final String icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: ListTile(
        onTap: onTap,
        tileColor: UColors.blue50,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        leading: CustomImage(imageSrc: icon, imageType: ImageType.svg),
        title: Text(title, style: context.tt.titleLarge),
        trailing: Icon(Icons.arrow_forward_ios),
      ),
    );
  }
}
