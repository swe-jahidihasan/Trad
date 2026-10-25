import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_app_bar.dart';
import 'package:trade_app/core/common/widets/custom_list_tile_profile.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/constants/app_assets.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';
import 'package:trade_app/core/routes/app_router.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> profileItem = [
      {"icon": AppAssets.cardMembership, "title": AppStrings.myMembership},
      {"icon": AppAssets.package_2, "title": AppStrings.myProducts},
      {"icon": AppAssets.swapHoriz, "title": AppStrings.swapRequests},
      {"icon": AppAssets.history, "title": AppStrings.swapHistory},
      {"icon": AppAssets.reviews, "title": AppStrings.myRatingAndComments},
      {"icon": AppAssets.settings, "title": AppStrings.settings},
    ];

    return Scaffold(
      appBar: CustomAppBar(onTap: () {}, appBarContent: AppStrings.myProfile),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: USizes.md.w,
            vertical: USizes.md.h,
          ),
          child: Column(
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: UColors.gray400,
                child: CircleAvatar(
                  radius: 38,
                  backgroundImage: AssetImage(AppAssets.kamal),
                ),
              ),
              USizes.spaceBtwItems.verticalSpace,
              CustomText(text: "Rakib Hossain", style: context.tt.titleLarge),
              USizes.spaceBtwItemsS.verticalSpace,
              CustomText(
                text: "Membership Status: Gold",
                style: context.tt.bodySmall,
              ),
              USizes.defaultSpace.verticalSpace,

              ...List.generate(profileItem.length, (index) {
                final item = profileItem[index];
                return CustomProfileListTile(
                  onTap: () {
                    switch (index) {
                      case 0:
                        AppRouter.pushNamed("myMembershipScreen");
                        break;
                      case 1:
                        AppRouter.pushNamed("myProductsScreen");
                        break;
                      case 2:
                        AppRouter.pushNamed("swapRequestScreen");
                        break;
                      case 3:
                        AppRouter.pushNamed("swapHistoryScreen");
                        break;
                      case 4:
                        AppRouter.pushNamed("myRatingScreen");
                        break;
                      case 5:
                        AppRouter.pushNamed("settingsScreen");
                        break;
                      default:
                    }
                  },
                  icon: item["icon"],
                  title: item["title"],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

