import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:trade_app/core/constants/app_assets.dart';
import 'package:trade_app/core/constants/colors.dart';

class BannerList extends StatelessWidget {
  const BannerList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: SizedBox(
            height: 150.h,
            width: double.infinity,
            child: CarouselSlider(
              items: [
                Container(
                  margin: EdgeInsets.only(left: 8.w),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    image: DecorationImage(
                      image: AssetImage(AppAssets.slider),
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ],
              options: CarouselOptions(
                autoPlay: true,
                autoPlayCurve: Curves.ease,
                pageSnapping: false,
              ),
            ),
          ),
        ),
        SmoothPageIndicator(
          controller: PageController(),
          count: 4,
          axisDirection: Axis.horizontal,
          effect: const ExpandingDotsEffect(
            expansionFactor: 2,
            spacing: 8.0,
            //radius: 4.0,
            dotWidth: 8.0,
            dotHeight: 8.0,
            paintStyle: PaintingStyle.fill,
            strokeWidth: 1.5,
            dotColor: UColors.blue50,
            activeDotColor: UColors.blue500,
          ),
        ),
      ],
    );
  }
}
