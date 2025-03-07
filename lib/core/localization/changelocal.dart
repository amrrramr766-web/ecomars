import 'package:ecomars/core/constant/AppTheme.dart';
import 'package:ecomars/core/services/services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LocalController extends GetxController {
  Locale? language;
  final MyServices myServices = Get.find();

  ThemeData appTheme =themeDataEnglish;

  void changeLang(String langCode) {
    Locale locale = Locale(langCode);
    myServices.sharedPreferences.setString('lang', langCode);
    appTheme =langCode =='ar'?themeDataArabic:themeDataEnglish;
    Get.changeTheme(appTheme);
    Get.updateLocale(locale);
  }

  @override
  void onInit() {
    String? sharedLang = myServices.sharedPreferences.getString('lang');

    if (sharedLang == "ar") {
      language = const Locale("ar");
      appTheme=themeDataArabic;
    } else if (sharedLang == "en") {
      language = const Locale("en");
      appTheme=themeDataEnglish;
    } else {
      appTheme=themeDataEnglish;

      language = Get.deviceLocale != null 
          ? Locale(Get.deviceLocale!.languageCode) 
          : const Locale("en"); // Default to English if null
    }

    super.onInit();
  }
}
