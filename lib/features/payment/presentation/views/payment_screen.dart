import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_Elevated_button.dart';
import 'package:trade_app/core/common/widets/custom_app_bar.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/constants/app_assets.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';
import 'package:trade_app/core/routes/app_router.dart';
import 'package:trade_app/features/payment/presentation/views/widgets/add_card_button.dart';
import 'package:trade_app/features/payment/presentation/views/widgets/card_list_tile.dart';
import 'package:trade_app/features/payment/presentation/views/widgets/payment_summery.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(onTap: () {
        AppRouter.pop();
      }, appBarContent: "Payment"),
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
                text: "Credit/Debit Card",
                style: context.tt.titleLarge,
              ),
              USizes.spaceBtwItems.verticalSpace,
              CardListTile(
                isSelect: true,
                cardImg: AppAssets.credit,
                cardNumber: "**** **** **** 2366",
                userName: "Rahim",
              ),
              CardListTile(
                isSelect: false,
                cardImg: AppAssets.visa,
                cardNumber: "**** **** **** 2366",
                userName: "Rahim",
              ),

              USizes.spaceBtwItems.verticalSpace,
              AddCardButton(),
              USizes.defaultSpace.verticalSpace,

              CustomText(text: "Payment Details", style: context.tt.titleLarge),

              PaymentSummary(subTotal: 19.99, discount: 00.00),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(child:
      Padding(
        padding: EdgeInsets.symmetric(
          horizontal: USizes.md.w,
          vertical: USizes.md.h,
        ),
        child: CustomElevatedButton(onPressed: (){}, text: "Proceed to Pay"),
      )
      ),
    );
  }
}


