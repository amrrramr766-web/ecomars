import 'package:ecomars/core/class/StatusRequest%20.dart';
import 'package:ecomars/core/constant/routs.dart';
import 'package:ecomars/core/functions/handlingData.dart';
import 'package:ecomars/data/dataSorse/remote/Forgetpassword/resetpassword.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
abstract class ResetpasswordController extends GetxController {
  goToSuccessResetPassword();
  showPassword();
}

class ResetpasswordControllerImp extends ResetpasswordController {
  GlobalKey<FormState> formstate = GlobalKey<FormState>();

  ResetpasswordData resetPasswordData = ResetpasswordData(Get.find());

  StatusRequest? statusRequest;

  late TextEditingController password;
  late TextEditingController repassword;

  String? email;

  @override
  showPassword() {}

  @override
  goToSuccessResetPassword() async {
    if (password.text != repassword.text) {
      Get.defaultDialog(title: "Warning", middleText: "Passwords do not match");
      return;
    }

    if (formstate.currentState!.validate()) {
      statusRequest = StatusRequest.loading;
      update();

      try {
        var response = await resetPasswordData.postdata(email!, password.text);
        print("Controller Response: $response");

        statusRequest = handelingData(response);

        response.fold(
          (status) {
            statusRequest = status;
          },
          (data) {
            if (data['status'] == "success") {
              Get.offNamed(AppRout.succsessResetPassword);
            } else {
              Get.defaultDialog(title: "Warning", middleText: "Try Again");
              statusRequest = StatusRequest.failure;
            }
          },
        );
      } catch (e) {
        print("Error: $e");
        statusRequest = StatusRequest.failure;
      }

      update();
    } else {
      print("Form validation failed");
    }
  }

  
 @override
void onInit() {
  print("Get.arguments: ${Get.arguments}"); // Debugging line
  email = Get.arguments?['email']; // Extract email safely
  print("Extracted email: $email"); // Debugging line

  if (email == null) {
    Get.defaultDialog(
      title: "Error",
      middleText: "Email not received. Please try again.",
    );
  }

  password = TextEditingController();
  repassword = TextEditingController();
  super.onInit();
}

  @override
  void dispose() {
    password.dispose();
    repassword.dispose();
    super.dispose();
  }
}