import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/constants/app_assets.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';
import 'package:trade_app/core/routes/app_router.dart';

class CustomMembershipCard extends StatefulWidget {
  const CustomMembershipCard({super.key});

  @override
  State<CustomMembershipCard> createState() => _CustomMembershipCardState();
}

class _CustomMembershipCardState extends State<CustomMembershipCard> {
  double _currentValue = 15000;
  final double _maxPoints = 150000;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        AppRouter.pushNamed("membershipTabScreen");
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: USizes.md.w,
          vertical: USizes.md.h,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          color: UColors.gold,
        ),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundColor: UColors.gray400,
                  child: CircleAvatar(
                    radius: 23,
                    backgroundImage: AssetImage(AppAssets.kamal),
                  ),
                ),
                USizes.spaceBtwItemsS.horizontalSpace,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: "Rakib Hossain",
                      style: context.tt.titleLarge?.copyWith(
                        color: UColors.white200,
                      ),
                    ),
                    4.verticalSpace,
                    CustomText(
                      text: "Membership Status: Gold",
                      style: context.tt.bodySmall?.copyWith(
                        color: UColors.white200,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            USizes.spaceBtwItemsS.verticalSpace,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CustomText(text: "Gold",style: context.tt.bodyLarge?.copyWith(color: UColors.white200)),
                CustomText(text: "Platinum",style: context.tt.bodyLarge?.copyWith(color: UColors.white200)),
                CustomText(text: "Diamond",style: context.tt.bodyLarge?.copyWith(color: UColors.white200)),
              ],
            ),
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                trackHeight: 12,
                activeTrackColor: Colors.blue,
                inactiveTrackColor: Colors.grey[300],
                thumbColor: Colors.white,
                overlayColor: Colors.blue.withValues(alpha: 0.2),
                thumbShape: const RoundSliderThumbShape(
                  enabledThumbRadius: 10.0,
                  elevation: 3,
                ),
                trackShape:  RoundedRectSliderTrackShape(),

              ),
              child: Slider(
                value: _currentValue,
                min: 0,
                max: _maxPoints,
                divisions: 3,
                onChanged: (newValue) {
                  setState(() {
                    _currentValue = newValue;
                  });
                },
              ),
            ),
           Row(
             mainAxisAlignment: MainAxisAlignment.center,
             children: [
               CustomText(text: "25,000",style: context.tt.titleMedium,),
               USizes.spaceBtwSections.horizontalSpace,
               CustomText(text: "1,00,000",style: context.tt.titleMedium,),
             ],
           )
          ],
        ),
      ),
    );
  }
}


