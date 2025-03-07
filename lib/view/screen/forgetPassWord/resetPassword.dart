import 'package:ecomars/controller/forgetpassword/resetPassWordController.dart';
import 'package:ecomars/core/class/StatusRequest%20.dart';

import 'package:ecomars/core/functions/validinput.dart';
import 'package:ecomars/view/widget/auth/CustomLoginButton.dart';
import 'package:ecomars/view/widget/auth/customTextFildAuth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class Resetpassword extends StatelessWidget {
  const Resetpassword({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ResetpasswordControllerImp());
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Reset Password',
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
      body: GetBuilder<ResetpasswordControllerImp>(
        builder:  (controller) =>
                controller.statusRequest == StatusRequest.loading
                    ? const Center(child: CircularProgressIndicator())
                    : controller.statusRequest == StatusRequest.none
            ? const Center(child: CircularProgressIndicator())
            : Container(
                padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 40.w),
                child: Form(
                  key: controller.formstate,
                  child: ListView(
                    children: [
                      SizedBox(height: 40.h),
                      CustomTextFieldAuth(
                        textHint: 'Enter your password',
                        iconField: Icons.lock_outlined,
                        labelText: "Password",
                        controller: controller.password,
                        icononTap: () {
                          controller.showPassword();
                        },
                        validator: (val) {
                          return validInput(val!, 3, 30, "password");
                        },
                        isNum: false,
                      ),
                      SizedBox(height: 25.h),
                      CustomTextFieldAuth(
                        textHint: 'Confirm password',
                        iconField: Icons.lock_outlined,
                        labelText: "Confirm Password",
                        controller: controller.repassword,
                        icononTap: () {
                          controller.showPassword();
                        },
                        validator: (val) {
                          return validInput(val!, 3, 30, 'password');
                        },
                        isNum: false,
                      ),
                      SizedBox(height: 25.h),
                      CustomLoginButton(
                        buttonName: "Save",
                        onPressed: () {
                          controller.goToSuccessResetPassword();
                        },
                      ),
                      SizedBox(height: 25.h),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}