
import 'dart:convert';

import 'package:ecomars/core/class/StatusRequest%20.dart';
import 'package:ecomars/core/constant/routs.dart';
import 'package:ecomars/core/functions/handlingData.dart';
import 'package:ecomars/data/dataSorse/remote/auth/viryficodesignup.dart';
import 'package:ecomars/linkAPI.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

abstract class VerifyCodeSignUpController extends GetxController {
  checkCode(String verfiyCodeSignUp);
}

class VerifyCodeSignUpControllerImp extends VerifyCodeSignUpController {
  String? email;

  StatusRequest? statusRequest;

  @override




  @override
  void onInit() {
    email = Get.arguments['email'];
    super.onInit();
  }
  
  @override
  checkCode (verfiyCodeSignUp) async {
    statusRequest = StatusRequest.loading;
    update();

    final url = Uri.parse(AppLink.verifyCodeSingup); // Replace with your API URL
    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: json.encode({
        'email': email,
        'code': verfiyCodeSignUp,
      }),
    );

    if (response.statusCode == 200) {
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == 'success') {
        Get.offNamed(AppRout.succsessSingUp);
      } else {
        Get.defaultDialog(
            title: "Warning",
            middleText: "Verify Code Not Correct");
      
      }
    } else {
      Get.defaultDialog(
          title: "Warning",
          middleText: "Verify Code Not Correct.");
      statusRequest = StatusRequest.failure;
    }

    update();
  }

}