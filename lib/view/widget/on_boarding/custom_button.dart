import 'package:ecomars/controller/on_boarding_controller.dart';
import 'package:ecomars/core/constant/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class Coustombutton extends GetView<OnBoardingControllerImpl> {
  const Coustombutton({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialButton(
      height: 50.h,
      minWidth: 300.w,
      onPressed: (){
        controller.next();
      },
      color: ColorApp.primaryColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12).w),
      child: Text("Continue",style: TextStyle(color: Colors.white,fontSize: 18.sp),),
    );
  }
}