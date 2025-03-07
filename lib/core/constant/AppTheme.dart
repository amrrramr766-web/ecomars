import 'package:ecomars/core/constant/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

ThemeData themeDataEnglish = ThemeData(
          textTheme: TextTheme(
            titleMedium: TextStyle(fontSize: 25.sp, fontWeight: FontWeight.bold,color: ColorApp.textColor),
            titleLarge:TextStyle(fontSize: 30.sp, fontWeight: FontWeight.bold,color: ColorApp.blackColor), 
            bodySmall: TextStyle(height: 2.h,color: ColorApp.textColor,fontWeight: FontWeight.bold,fontSize: 16.sp,),
            bodyMedium: TextStyle(height: 2.h,color: ColorApp.textColor,fontWeight: FontWeight.bold,fontSize: 14.sp,),
          ),
        fontFamily: "Cairo",
        primarySwatch: Colors.blue,
        );


        ThemeData themeDataArabic = ThemeData(
          textTheme: TextTheme(
            titleMedium: TextStyle(fontSize: 25.sp, fontWeight: FontWeight.bold,color: ColorApp.textColor),
            titleLarge:TextStyle(fontSize: 30.sp, fontWeight: FontWeight.bold,color: ColorApp.blackColor), 
            bodySmall: TextStyle(height: 2.h,color: ColorApp.textColor,fontWeight: FontWeight.bold,fontSize: 16.sp,),
            bodyMedium: TextStyle(height: 2.h,color: ColorApp.textColor,fontWeight: FontWeight.bold,fontSize: 14.sp,),
          ),
        fontFamily: "Cairo",
        primarySwatch: Colors.blue,
        );