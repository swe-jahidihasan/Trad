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

class AddressScreen extends StatelessWidget {
  const AddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> formFields = [
      {
        "label": "Country",
        "isDropdown": true,
        "items": ["US", "UK", "BD"],
      },
      {"label": "City", "isDropdown": false, "hint": "New york"},
      {"label": "Zip code", "isDropdown": false, "hint": 25623},
      {"label": "Street address", "isDropdown": false, "hint": "123 Main road"},
    ];

    return Scaffold(
      appBar: CustomAppBar(onTap: () {
        AppRouter.pop();
      }, appBarContent: AppStrings.addresss),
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
                text: AppStrings.fillUpYourAddressDetails,
                style: context.tt.titleLarge,
              ),

              CustomText(text: "Post Details:", style: context.tt.titleLarge),
              USizes.spaceBtwItemsS.verticalSpace,
              ...formFields.map((field) {
                bool isDropdown = field["isDropdown"] ?? false;
                List<String> dropdownItems = field["items"] ?? [];

                return Padding(
                  padding: EdgeInsets.only(bottom: USizes.spaceBtwItemsS.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: field["label"],
                        style: context.tt.titleMedium,
                      ),
                      USizes.spaceBtwItemsS.verticalSpace,

                      isDropdown
                          ? Container(
                              padding: EdgeInsets.symmetric(horizontal: 12.w),
                              width: double.infinity,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade400),
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: null,
                                  hint: Text("Select ${field["label"]}"),
                                  items: dropdownItems.map((String item) {
                                    return DropdownMenuItem<String>(
                                      value: item,
                                      child: Text(item),
                                    );
                                  }).toList(),
                                  onChanged: (String? v) {},
                                ),
                              ),
                            )
                          : CustomTextField(hintText: field["hint"].toString()),
                    ],
                  ),
                );
              }),

              USizes.defaultSpace.verticalSpace,
              CustomElevatedButton(onPressed: () {}, text: AppStrings.update),
            ],
          ),
        ),
      ),
    );
  }
}
