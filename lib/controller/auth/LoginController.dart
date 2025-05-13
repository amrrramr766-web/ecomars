import 'package:ecomars/core/class/StatusRequest%20.dart';
import 'package:ecomars/core/constant/routs.dart';
import 'package:ecomars/core/services/services.dart';
import 'package:ecomars/data/dataSorse/remote/auth/login.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

abstract class LoginController extends GetxController {
  login();
  goToSignUp();
  goToForgetPassword();
}

class LoginControllerImp extends LoginController {
  LoginData loginData = LoginData(Get.find());

  GlobalKey<FormState> formstate = GlobalKey<FormState>();
MyServices myServices = Get.find();
  late TextEditingController email;
  late TextEditingController password;

  bool isshowpassword = true;

  StatusRequest? statusRequest;

  showPassword() {
    isshowpassword = isshowpassword == true ? false : true;
    update();
  }

  @override
  login() async {
    if (formstate.currentState!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      var response = await loginData.postdata(
           email.text, password.text,);
      response.fold((l) {
        statusRequest = StatusRequest.failure;
        Get.defaultDialog(title: "Error", middleText: "Server error occurred. Please try again later.");
      }, (r) {
        if (r['status'] == "success") {
          statusRequest = StatusRequest.success;
         myServices.sharedPreferences.setString("id", r['data']['users_id'].toString()) ;
          myServices.sharedPreferences.setString("username", r['data']['users_name']) ;
          myServices.sharedPreferences.setString("email", r['data']['users_email']) ;
          myServices.sharedPreferences.setString("phone", r['data']['users_phone']) ;
          myServices.sharedPreferences.setString("step", "2") ;

          Get.offNamed(AppRout.home);
        } else {
          Get.defaultDialog(
              title: "ُWarning", middleText: "Email Or Password Not Correct");
          statusRequest = StatusRequest.failure;
        
        }
      });
      update();
    }
  }

  @override
  goToSignUp() {
    Get.offNamed(AppRout.singUp);
  }

  @override
  void onInit() {
    FirebaseMessaging.instance.getToken().then((value) {
      String? token = value;
      print("=====token===$token");
    });
    email = TextEditingController();
    password = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  goToForgetPassword() {
    Get.toNamed(AppRout.forgetpassWord);
  }
}
