
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/constants/colors.dart';

class CustomCategories extends StatelessWidget {
  final String image;
  final String name;
  final VoidCallback onTap;

  const CustomCategories({
    super.key,
    required this.image,
    required this.name,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
         Container(
           height: 100,
           decoration: BoxDecoration(
             borderRadius: BorderRadius.circular(4),

           ),
             child: Image.asset(image)),
          SizedBox(height: 6.h),
          CustomText(
            color: UColors.black500,
            text: name,
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }
}