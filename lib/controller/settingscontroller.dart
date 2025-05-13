import 'package:ecomars/core/constant/routs.dart';
import 'package:ecomars/core/services/services.dart';

import 'package:get/get.dart';

class SettingsController extends GetxController {
  MyServices myServices = Get.find();

  logout() {
    myServices.sharedPreferences.clear();
    Get.offAllNamed(AppRout.login) ; 
  }
}