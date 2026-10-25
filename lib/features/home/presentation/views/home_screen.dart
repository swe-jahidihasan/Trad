import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/features/home/presentation/views/widgets/banner_list.dart';
import 'package:trade_app/features/home/presentation/views/widgets/home_app_bar.dart';
import 'package:trade_app/features/home/presentation/views/widgets/membership_package.dart';
import 'package:trade_app/features/home/presentation/views/widgets/popular_category.dart';
import 'package:trade_app/features/home/presentation/views/widgets/popular_products.dart';
import 'package:trade_app/features/home/presentation/views/widgets/top_products.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: USizes.md.w,
            vertical: USizes.md.h,
          ),
          child: Column(
            children: [
              // home app bar
              HomeAppBar(),

              // banner
              BannerList(),
              USizes.spaceBtwItems.verticalSpace,

              //popularCategory
              PopularCategory(),

              TopProducts(),
              // top products
              USizes.spaceBtwItems.verticalSpace,

              //membership package
              MemberShipPackage(),
              USizes.spaceBtwItems.verticalSpace,

              //popular products
              PopularProducts(),
            ],
          ),
        ),
      ),
    );
  }
}
