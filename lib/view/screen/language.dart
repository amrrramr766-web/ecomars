import 'package:ecomars/core/constant/routs.dart';
import 'package:ecomars/core/localization/changelocal.dart';
import 'package:ecomars/view/widget/lang/cusotom_Button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Language extends GetView<LocalController> { // Ensure correct controller name
  const Language({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("1".tr), // Ensure this key exists in translation files

          CusotomLangbutton( // Correct widget name
            text: "AR",
            onPressed: () {
  Get.find<LocalController>().changeLang("ar");
  Get.offNamed(AppRout.on_boarding);
},

          ),
          const SizedBox(height: 24),
          CusotomLangbutton(
            text: "EN",
            onPressed: () {
              controller.changeLang("en");Get.offNamed(AppRout.on_boarding);
            },
          ),
        ],
      ),
    );
  }
}
