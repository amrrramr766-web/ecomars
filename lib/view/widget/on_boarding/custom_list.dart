import 'package:ecomars/controller/on_boarding_controller.dart';
import 'package:ecomars/core/constant/color.dart';
import 'package:ecomars/data/dataSorse/static%20data/static.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';

class CustomList extends StatelessWidget {
  const CustomList({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OnBoardingControllerImpl>(
      builder: (controller) => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(onBoardingList.length, (index) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOutCubic,
            height: 5.h,
            width: controller.currentIndex == index ? 20.w : 5.w,
            margin: EdgeInsets.only(right: 5.w),
            decoration: BoxDecoration(
              color: controller.currentIndex == index ? ColorApp.primaryColor : ColorApp.textColor,
              borderRadius: BorderRadius.circular(5),
            ),
          );
        }),
      ),
    );
  }
}
