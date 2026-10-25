import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_app_bar.dart';
import 'package:trade_app/core/constants/app_assets.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/routes/app_router.dart';
import 'package:trade_app/features/categories/presentation/views/widgets/categories_items.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> categories = [
      {"title": "Electronics", "image": AppAssets.home},
      {"title": "Mobile & Accessories", "image": AppAssets.cars},
      {"title": "Vehicles", "image": AppAssets.cars},
      {"title": "Home & Living", "image": AppAssets.home},
      {"title": "Sports & Fitness", "image": AppAssets.cars},
      {"title": "Jewelry", "image": AppAssets.cars},
      {"title": "Jewelry", "image": AppAssets.cars},
      {"title": "Jewelry", "image": AppAssets.cars},
      {"title": "Jewelry", "image": AppAssets.cars},
    ];

    return Scaffold(
      appBar: CustomAppBar(onTap: () {
        AppRouter.pop();
      }, appBarContent: AppStrings.categories),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(USizes.md.r),
          child: GridView.builder(
            itemCount: categories.length,
            scrollDirection: Axis.vertical,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12.h,
              mainAxisSpacing: 16.w,
              mainAxisExtent: 150.h,
            ),
            itemBuilder: (context, index) {
              final item = categories[index];
              return CategoriesItem(
                onTap: () {
                  AppRouter.pushNamed("subCategoriesScreen");
                },
                title: item["title"],
                image: item["image"],
              );
            },
          ),
        ),
      ),
    );
  }
}

