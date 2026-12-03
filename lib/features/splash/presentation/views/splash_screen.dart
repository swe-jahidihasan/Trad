import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trade_app/core/common/widets/custom_image.dart';
import 'package:trade_app/core/constants/app_assets.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/routes/app_router.dart';


class SplashScreen extends StatefulWidget{
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  
  Future<void> nextPage()async{
    await Future.delayed(const Duration(milliseconds: 500));
    AppRouter.goNamed("signInScreen");
  }
  
  @override
  void initState() {
    nextPage();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CustomImage(
          imageSrc: AppAssets.logo,
          imageType: ImageType.png,
          imageColor: UColors.primary,
          size: 300.w,
        ),
      ),
    );
  }
}