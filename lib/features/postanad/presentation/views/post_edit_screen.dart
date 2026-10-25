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
import 'package:trade_app/features/postanad/presentation/views/widgets/add_photo_container.dart';

class PostEditScreen extends StatelessWidget {
  const PostEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> formFields = [
      {
        "label": "Product Category",
        "isDropdown": false,
        "hint": "Mobile&Accessories",
      },
      {
        "label": "Sub Category",
        "isDropdown": true,
        "items": ["Television", "Mobile", "Laptop"],
      },
      {"label": "Product Title", "isDropdown": false, "hint": "Samsung Galaxy"},
      {"label": "Condition", "isDropdown": false,"hint" : "Used"},
      {"label": "Destination", "isDropdown": false,"hint" : "Galaxy S22 Ultra, a powerhouse of performance and aesthetics. Its sleek design features a smooth curved display, crafted from premium armor aluminum. With the option of dual SIM, the S22 Ultra marries style and functionality seamlessly. The integrated stylus ensures precise input, while the vibrant 6.8"},
      {"label": "Address", "isDropdown": false},
      {"label": "Description", "isDropdown": false, "isDescription": true},
    ];

    return Scaffold(
      appBar: CustomAppBar(onTap: () {
        AppRouter.pop();
      }, appBarContent: "Edit post:"),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: USizes.md.w,
            vertical: USizes.md.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(text: "Post Details", style: context.tt.titleLarge),
              USizes.spaceBtwItemsS.verticalSpace,
              ...formFields.map((field) {
                bool isDropdown = field["isDropdown"] ?? false;
                bool isDescription = field["isDescription"] ?? false;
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
                          : isDescription
                          ? CustomTextField(maxLines: 4)
                          :  CustomTextField(hintText: field["hint"],),
                    ],
                  ),
                );
              }),

              CustomText(
                text: AppStrings.addPhoto,
                style: context.tt.titleMedium,
              ),
              USizes.spaceBtwItemsS.verticalSpace,

              Row(children: [AddPhotoContainer()]),
              USizes.spaceBtwItems.verticalSpace,
              CustomElevatedButton(onPressed: () {
                AppRouter.goNamed("navBar");
              }, text: AppStrings.update),
            ],
          ),
        ),
      ),
    );
  }
}
