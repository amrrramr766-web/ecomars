import 'package:ecomars/core/class/StatusRequest%20.dart';
import 'package:ecomars/core/constant/routs.dart';
import 'package:ecomars/data/dataSorse/remote/Forgetpassword/checkemail.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class Forgetpasswordcontroller extends GetxController {
  checkemail();
}

class ForgetpasswordcontrollerImp extends Forgetpasswordcontroller {
  final GlobalKey<FormState> formstate = GlobalKey<FormState>();
  StatusRequest? statusRequest; // Initialize with a default value
  late TextEditingController email;

  CheckemailData checkemailData = CheckemailData(Get.find());

  @override
  void onInit() {
    email = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    email.dispose();
    super.dispose();
  }

  @override
  checkemail() async {
    try {
      print("Checking email: ${email.text}"); // Debug print

      statusRequest = StatusRequest.loading;
      update();

      var response = await checkemailData.postdata(email.text);

      print("Response received: $response"); // Debug print

      response.fold(
        (failure) {
          print("Failure: $failure"); // Debug print
          statusRequest = failure;
          Get.defaultDialog(
            title: "Error",
            middleText: "Server error occurred. Please try again later."
          );
        },
        (data) {
          print("Data: $data"); // Debug print
          if (data['status'] == "success") {
            statusRequest = StatusRequest.success;
            Get.offNamed(
              AppRout.VerfiyCode,
              arguments: {'email': email.text}
            );
          } else {
            statusRequest = StatusRequest.failure;
            Get.defaultDialog(
              title: "Warning",
              middleText: data['message'] ?? "Email not found"
            );
          }
        }
      );
    } catch (e) {
      print("Exception: $e"); // Debug print
      statusRequest = StatusRequest.serverfailure;
      Get.defaultDialog(
        title: "Error",
        middleText: "An error occurred. Please try again."
      );
    } finally {
      update();
    }
  }
}