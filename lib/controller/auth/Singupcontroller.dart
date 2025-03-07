import 'package:ecomars/core/class/StatusRequest%20.dart';
import 'package:ecomars/core/constant/routs.dart';
import 'package:ecomars/data/dataSorse/remote/auth/singupData.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class SignUpController extends GetxController {
  signUp();
  goToSignIn();
  showPassword();
}

class SignUpControllerImp extends SignUpController {
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  late TextEditingController username;
  late TextEditingController email;
  late TextEditingController phone;
  late TextEditingController password;
  StatusRequest? statusRequest;
  bool isshowpassword = true;
  SignUpData signupData = SignUpData(Get.find());

  @override
  @override
signUp() async {
    if (formstate.currentState!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      var response = await signupData.postdata(
          username.text, email.text, password.text, phone.text);
      response.fold((l) {
        statusRequest = l;
        Get.defaultDialog(title: "Error", middleText: "Server error occurred. Please try again later.");
      }, (r) {
        if (r['status'] == "success") {
          statusRequest = StatusRequest.success;
          Get.offNamed(AppRout.VerfiyCodeSingup, arguments: {'email': email.text});
        } else {
          statusRequest = StatusRequest.failure;
          Get.defaultDialog(title: "Warning", middleText: "Phone Number Or Email Already Exists");
        }
      });
      update();
    } else {
      Get.defaultDialog(title: "Warning", middleText: "Please fill in the required fields");
    }
  }


  

  

  @override
  void onInit() {
    username = TextEditingController();
    email = TextEditingController();
    phone = TextEditingController();
    password = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    username.dispose();
    email.dispose();
    phone.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  showPassword() {
    isshowpassword = !isshowpassword;
    update();
  }

  @override
  goToSignIn() {
    Get.offNamed(AppRout.login);
  }
}