import 'package:ecomars/controller/on_boarding_controller.dart';
import 'package:ecomars/core/constant/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ecomars/data/dataSorse/static%20data/static.dart';
import 'package:get/get.dart';

class SliderPage extends GetView<OnBoardingControllerImpl> {
  const SliderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: controller.pageController,
      onPageChanged:(value) {
        controller.onPageChanged(value);
      
      },
      itemCount: onBoardingList.length,
      itemBuilder: (context, i) => Column(
        children: [
          Text(
            onBoardingList[i].title,
            style: TextStyle(fontSize: 25.sp, fontWeight: FontWeight.bold,color: ColorApp.textColor),

          ),
          SizedBox(height: 80.h),
          Image.asset(
            onBoardingList[i].image,
            height: 200.h,
            width: 200.w,
          ),
          SizedBox(height: 80.h),
          Container(
            width: double.infinity,
            alignment: Alignment.center,
            child: Text(
              onBoardingList[i].description,
              textAlign: TextAlign.center,
              style: TextStyle(height: 2.h,color: ColorApp.textColor,fontWeight: FontWeight.bold,fontSize: 16.sp,),
            ),
          ),
        ],
      ),
    );
  }
}