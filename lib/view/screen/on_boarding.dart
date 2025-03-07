import 'package:ecomars/controller/on_boarding_controller.dart';
import 'package:ecomars/view/widget/on_boarding/custom_button.dart';
import 'package:ecomars/view/widget/on_boarding/custom_list.dart';
import 'package:ecomars/view/widget/on_boarding/slider_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class OnBoarding extends StatelessWidget {
  const OnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
   Get.put(OnBoardingControllerImpl());
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const Expanded(
              flex: 3,
              child: SliderPage()
            ),
            Expanded(
              flex: 1,
              child: Column(
              children: [
                const CustomList(),
                SizedBox(height: 50.h,),
               const Coustombutton(),
              ],
            ))
          ],
        ),
      ),
    );
  }
}