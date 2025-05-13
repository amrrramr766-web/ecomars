import 'dart:convert';
import 'package:ecomars/core/class/StatusRequest%20.dart';
import 'package:ecomars/core/constant/routs.dart';
import 'package:ecomars/linkAPI.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

abstract class Verifycodecontroler extends GetxController {
  Future<void> checkCode(String verifyCodeSignUp);
}

class VerifycodecontrolerImp extends Verifycodecontroler {
  var email;
  StatusRequest statusRequest = StatusRequest.none;

  @override
  void onInit() {
    email = Get.arguments['email'];
    super.onInit();
  }

  @override
  Future<void> checkCode(String verifyCodeSignUp) async {
    statusRequest = StatusRequest.loading;
    update();

    try {
      final url = Uri.parse(AppLink.verifycodessignup);
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: json.encode({
          'email': email,
          'code': verifyCodeSignUp,
        }),
      );

   final responseBody = json.decode(response.body);
      if (response.statusCode == 200 && responseBody['status'] == 'success') {
        statusRequest = StatusRequest.success;
        print("====================$email");
        Get.offNamed(AppRout.reSetPaswword, arguments: {'email':email });
      } else {
        statusRequest = StatusRequest.failure;
        Get.defaultDialog(title: "Warning", middleText: responseBody['message'] ?? "Verify Code Not Correct.");
      }
    } catch (e) {
      statusRequest = StatusRequest.failure;
      Get.defaultDialog(title: "Error", middleText: "Something went wrong. Please try again.");
    }

    update();
  }
}