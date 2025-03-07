import 'package:ecomars/core/services/services.dart';
import 'package:ecomars/data/dataSorse/static%20data/static.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class OnBoardingController extends GetxController {
  void next();
  void onPageChanged(int index);
}

class OnBoardingControllerImpl extends OnBoardingController {
  int currentIndex = 0;

  late PageController pageController;

  MyServices myServices= Get.find();

  @override
  void next() {
    currentIndex++;
    if (currentIndex >= onBoardingList.length) {
      myServices.sharedPreferences.setString('onBoarding', '1');
      Get.offAllNamed('/login');
    }
   pageController.animateToPage(currentIndex, duration: const Duration(microseconds: 500), curve: Curves.easeInOut);
  }

  @override
  void onPageChanged(int index) {
    currentIndex = index;
    update();
  }

  @override
  void onInit(){
    pageController = PageController();
    super.onInit();
  }
}
