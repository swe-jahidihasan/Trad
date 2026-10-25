import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_app_bar.dart';
import 'package:trade_app/core/common/widets/custom_product_container.dart';
import 'package:trade_app/core/constants/app_assets.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/routes/app_router.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(onTap: () { AppRouter.pop();

      }, appBarContent: "Television"),
      body: SafeArea(
        child: GridView.builder(
          padding: EdgeInsets.symmetric(
            horizontal: USizes.md.w,
            vertical: USizes.md.h,
          ),
          itemCount: 12,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 0.0,
            mainAxisSpacing: 0.0,
            mainAxisExtent: 210,
          ),
          itemBuilder: (context, index) {
            return CustomProductContainer(
              onTap: (){},
              image: AppAssets.television,
              title: "Mercedes-Benz cl..",
              price: 25000.toString(),
            );
          },
        ),
      ),
    );
  }
}
