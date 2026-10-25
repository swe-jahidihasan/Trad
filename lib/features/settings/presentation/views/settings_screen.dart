import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_app_bar.dart';
import 'package:trade_app/core/common/widets/custom_list_tile_profile.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/constants/app_assets.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/routes/app_router.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final List<Map<String, dynamic>> profileItem = [
      {"icon": AppAssets.person, "title": AppStrings.accountInfo},
      {"icon": AppAssets.key, "title": AppStrings.changePassword},
      {"icon": AppAssets.language, "title": AppStrings.language},
      {"icon": AppAssets.myLocation, "title": AppStrings.addresss},
      {"icon": AppAssets.report, "title": AppStrings.termsAndConditions},
      {"icon": AppAssets.verifiedUser, "title": AppStrings.privacyPolicy},
      {"icon": AppAssets.help, "title": AppStrings.helpCenter},
    ];

    return Scaffold(
      appBar: CustomAppBar(onTap: () {AppRouter.pop();}, appBarContent: AppStrings.settings),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: USizes.md.w,
            vertical: USizes.md.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(text: AppStrings.general),
              USizes.spaceBtwItems.verticalSpace,

              ...List.generate(profileItem.length, (index) {
                final item = profileItem[index];
                return CustomProfileListTile(
                  onTap: () {
                    switch (index) {
                      case 0:
                        AppRouter.pushNamed("accountInfoScreen");
                        break;
                      case 1:
                        AppRouter.pushNamed("changePasswordScreen");
                        break;
                      case 2:
                        AppRouter.pushNamed("languageScreen");
                        break;
                      case 3:
                        AppRouter.pushNamed("addressScreen");
                        break;
                      case 4:
                        AppRouter.pushNamed("teamAndConditionScreen");
                        break;
                      case 5:
                        AppRouter.pushNamed("privacyAndPolicyScreen");
                        break;
                      case 6:
                        AppRouter.pushNamed("helpCenterScreen");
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
