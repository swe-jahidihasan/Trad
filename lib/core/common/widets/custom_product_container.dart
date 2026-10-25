import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';
import 'package:trade_app/core/routes/app_router.dart';

class CustomProductContainer extends StatelessWidget {
  const CustomProductContainer({
    super.key,
    required this.onTap,
    required this.image,
    required this.title,
    required this.price,
    this.icon,
    this.myProduct = false,
  });

  final VoidCallback onTap;
  final String image;
  final String title;
  final String price;
  final IconData? icon;
  final bool myProduct;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.all(8),
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(width: 1, color: Color(0xffD7D7D7)),
          color: context.isDark ? UColors.black400 :  Color(0xFFF4F4F4),
        ),
        alignment: Alignment.center,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: 120.h,
                  alignment: Alignment.center,
                  child: Image.asset(image, fit: BoxFit.cover),
                ),
               if(myProduct) Positioned(
                  top: 0,
                  right: 0,
                  child: InkWell(
                    onTap: () {
                      AppRouter.pushNamed("productDetailsScreen");
                    },
                    child: CircleAvatar(
                      radius: 14.r,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.edit_outlined,
                        size: 14.sp,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            CustomText(
              text: title,
              style: context.tt.titleLarge?.copyWith(
                overflow: TextOverflow.ellipsis,
              ),
            ),
            2.verticalSpace,
            Row(
              children: [
                CustomText(text: "Value:", style: context.tt.bodyLarge),
                Expanded(
                  child: CustomText(
                    text: "\$$price",
                    style: context.tt.titleLarge?.copyWith(
                      color: UColors.primary,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
