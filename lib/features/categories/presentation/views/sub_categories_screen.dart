import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_app_bar.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';
import 'package:trade_app/core/routes/app_router.dart';

class SubCategoriesScreen extends StatelessWidget {
  const SubCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> subCategories = [
      "Television",
      "Computer & Laptop",
      "Washing Machine",
      "Cameras",
      "Ovens",
      "Air Conditions",
      "Geyser"
    ];
    return Scaffold(
      appBar: CustomAppBar(onTap: (){
        AppRouter.pop();
      },appBarContent: AppStrings.subCategory,),
      body: SafeArea(child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: USizes.md.w,vertical: USizes.md.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ...List.generate(subCategories.length, (index) {
              return Column(
                children: [
                  InkWell(
                    onTap: () {
                      AppRouter.pushNamed("productListScreen");
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 6.h),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            subCategories[index],
                            style: context.tt.titleMedium,
                          ),
                          Icon(
                            Icons.arrow_forward_ios,
                            size: 16.r,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Divider(
                    thickness: 1,
                  ),
                ],
              );
            })
          ],
        ),
      )),
    );
  }
}
