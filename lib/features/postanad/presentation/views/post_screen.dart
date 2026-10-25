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

class PostScreen extends StatelessWidget {
  const PostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> formFields = [
      {
        "label": "Product Category",
        "isDropdown": true,
        "items": ["Electronics", "Vehicles", "Home & Living"],
      },
      {
        "label": "Sub Category",
        "isDropdown": false,
      },
      {"label": "Product Title", "isDropdown": false},
      {
        "label": "Condition",
        "isDropdown": false,
      },
      {"label": "Destination", "isDropdown": false},
      {"label": "Address", "isDropdown": false},
      {"label": "Description", "isDropdown": false, "isDescription": true},
    ];

    return Scaffold(
      appBar: CustomAppBar(onTap: () {
        AppRouter.pop();
      }, appBarContent: "Post an Ad:"),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: USizes.md.w,
            vertical: USizes.md.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              CustomText(text: "Post Details:",style: context.tt.titleLarge,),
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
                          : const CustomTextField(),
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
                AppRouter.pushNamed("postEditScreen");
              }, text: AppStrings.postAd),
            ],
          ),
        ),
      ),
    );
  }
}
