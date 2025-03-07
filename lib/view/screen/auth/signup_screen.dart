import 'package:ecomars/controller/auth/Singupcontroller.dart';
import 'package:ecomars/core/class/StatusRequest .dart';
import 'package:ecomars/core/class/handlingdata.dart';
import 'package:ecomars/core/functions/validinput.dart';
import 'package:ecomars/view/widget/auth/CustomLoginButton.dart';
import 'package:ecomars/view/widget/auth/TextSingUp.dart';
import 'package:ecomars/view/widget/auth/customAuth.dart';
import 'package:ecomars/view/widget/auth/customBodyText.dart';
import 'package:ecomars/view/widget/auth/customTextFildAuth.dart';
import 'package:ecomars/view/widget/auth/customTitleauth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Sign Up',
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
      body: GetBuilder<SignUpControllerImp>(
        builder: (controller) => HandlingDataRequest(
          statusRequest: controller.statusRequest=StatusRequest.none,
          widget: Container(
            padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 40.w),
            child: Form(
              key: controller.formstate,
              child: ListView(
                children: [
                  const LogoAuth(),
                  const CoustomTiltelText(title: "Register Account"),
                  const Custombodytext(
                    bodyText: 'Complete your details or continue\nwith social media'
                  ),
                  SizedBox(height: 40.h),
                  
                  CustomTextFieldAuth(
                    textHint: 'Enter your username',
                    iconField: Icons.person_outline,
                    labelText: "Username",
                    controller: controller.username,
                    validator: (val) {
                      return validInput(val!, 3, 20, "username");
                    },
                    isNum: false,
                  ),
                  SizedBox(height: 25.h),

                  CustomTextFieldAuth(
                    textHint: 'Enter your email',
                    iconField: Icons.email_outlined,
                    labelText: "Email",
                    controller: controller.email,
                    validator: (val) {
                      return validInput(val!, 3, 40, "email");
                    },
                    isNum: false,
                  ),
                  SizedBox(height: 25.h),

                  CustomTextFieldAuth(
                    textHint: 'Enter your phone',
                    iconField: Icons.phone_android_outlined,
                    labelText: "Phone",
                    controller: controller.phone,
                    validator: (val) {
                      return validInput(val!, 7, 15, "phone");
                    },
                    isNum: true,
                  ),
                  SizedBox(height: 25.h),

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

                  CustomLoginButton(
                    buttonName: "Sign Up",
                    onPressed: () {
                        controller.signUp();
                      
                    },
                  ),
                  SizedBox(height: 25.h),

                  TextSingUP(
                    textone: "Already have an account?",
                    textwo: "Sign In",
                    onTap: () {
                      controller.goToSignIn();
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}