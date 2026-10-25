import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_Elevated_button.dart';
import 'package:trade_app/core/common/widets/custom_app_bar.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/common/widets/custom_text_field.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';
import 'package:trade_app/core/routes/app_router.dart';

class RegistrationScreen3 extends StatelessWidget {
  const RegistrationScreen3({super.key});

  @override
  Widget build(BuildContext context) {
    final List<dynamic> travelStartFields = [
      AppStrings.destination,
      AppStrings.state,
      AppStrings.city,
      AppStrings.country,
    ];
    final List<dynamic> travelEndFields = [
      AppStrings.destination,
      AppStrings.state,
      AppStrings.city,
      AppStrings.country,
    ];

    final List<String> purposeOptions = [
      "Business",
      "Pleasure",
      "Recreational",
    ];

    return Scaffold(
      appBar: CustomAppBar(
        appBarContent: AppStrings.preApprovalQuestions,
        onTap: () {
          AppRouter.pop();
        },
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: USizes.md.w,
            vertical: USizes.md.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: AppStrings.pleaseFillUpThisForm,
                style: context.tt.titleLarge,
              ),
              USizes.spaceBtwItems.verticalSpace,

              CustomText(
                text: AppStrings.datesOfTravel,
                style: context.tt.titleLarge,
              ),
              USizes.spaceBtwItemsS.verticalSpace,
              CustomTextField(),
              USizes.spaceBtwItems.verticalSpace,

              CustomText(
                text: AppStrings.travelStart,
                style: context.tt.titleLarge,
              ),
              USizes.spaceBtwItems.verticalSpace,
              ...List.generate(travelStartFields.length, (index) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: travelStartFields[index],
                      style: context.tt.titleLarge,
                    ),
                    USizes.spaceBtwItemsS.verticalSpace,
                    CustomTextField(),
                    USizes.spaceBtwItems.verticalSpace,
                  ],
                );
              }),

              CustomText(
                text: AppStrings.travelEnd,
                style: context.tt.titleLarge,
              ),
              USizes.spaceBtwItems.verticalSpace,

              ...List.generate(travelEndFields.length, (index) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: travelEndFields[index],
                      style: context.tt.titleLarge,
                    ),
                    USizes.spaceBtwItemsS.verticalSpace,
                    CustomTextField(),
                    USizes.spaceBtwItems.verticalSpace,
                  ],
                );
              }),
              CustomText(
                text: AppStrings.purposeOfTravel,
                style: context.tt.titleLarge,
              ),
              USizes.spaceBtwItems.verticalSpace,

              ...purposeOptions.map((option) {
                return SizedBox(
                  height: 36.h,
                  child: RadioListTile<String>(
                    title: Text(option, style: context.tt.bodyLarge),
                    value: option,
                    groupValue: null,
                    onChanged: (value) {},
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                  ),
                );
              }),
              USizes.spaceBtwItems.verticalSpace,

              CustomElevatedButton(
                onPressed: () {
                  AppRouter.pushNamed('addCardInfoScreen');
                },
                text: AppStrings.submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
