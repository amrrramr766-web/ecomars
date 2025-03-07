import 'package:ecomars/core/class/StatusRequest%20.dart';
import 'package:ecomars/core/constant/routs.dart';
import 'package:ecomars/core/functions/handlingData.dart';
import 'package:ecomars/data/dataSorse/remote/auth/singupData.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

abstract class SignUpController extends GetxController {
  signUp();
  goToSignIn();
}

class SignUpControllerImp extends SignUpController {
  GlobalKey<FormState> formstate = GlobalKey<FormState>();

  late TextEditingController username;
  late TextEditingController email;
  late TextEditingController phone;
  late TextEditingController password;

   StatusRequest? statusRequest;

  SignUpData signupData = SignUpData(Get.find());

  List data = [];

  @override
  signUp() async {
    if (formstate.currentState!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      var response = await signupData.postdata(
          username.text, password.text, email.text, phone.text);
      print("=============================== Controller $response ");
      statusRequest = handelingData(response);
      if (StatusRequest.success == statusRequest) {
        response.fold((left) {
          // Handle the failure case
          Get.defaultDialog(title: "Warning", middleText: "Phone Number Or Email Already Exists");
          statusRequest = StatusRequest.failure;
        }, (right) {
          // Handle the success case
          if (right['status'] == "success") {
            // data.addAll(right['data']);
            Get.offNamed(AppRout.VerfiyCodeSingup, arguments: {
              "email": email.text
            });
          } else {
            Get.defaultDialog(title: "Warning", middleText: "Phone Number Or Email Already Exists");
            statusRequest = StatusRequest.failure;
          }
        });
      }
      update();
    } else {
      // Handle form validation failure
    }
  }


  @override
  goToSignIn() {
    Get.offNamed(AppRout.login);
  }

  @override
  void onInit() {
    username = TextEditingController();
    phone = TextEditingController();
    email = TextEditingController();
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
}