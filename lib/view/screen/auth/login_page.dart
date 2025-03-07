import 'package:ecomars/controller/auth/LoginController.dart';
import 'package:ecomars/core/class/StatusRequest%20.dart';
import 'package:ecomars/core/constant/color.dart';
import 'package:ecomars/core/constant/routs.dart';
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

class Login extends StatelessWidget {
  const Login({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: ColorApp.primaryColor,
        elevation: 0.0,
        title: Text('Sign In',
            style: Theme.of(context)
                .textTheme
                .bodyLarge!
                .copyWith(color: ColorApp.textColor)),
      ),
      body: WillPopScope(
         
          onWillPop: () async {
            return true;
          },
          child: GetBuilder<LoginControllerImp>(
            builder: (controller) =>
                controller.statusRequest == StatusRequest.loading
                    ? const Center(child: CircularProgressIndicator())
                    : controller.statusRequest == StatusRequest.none
                        ? Center(
                            child: Text(
                              'Error occurred. Please try again.',
                              style: TextStyle(color: Colors.red),
                            ),
                          )
                        : Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 15, horizontal: 30),
                            child: Form(
                              key: controller.formstate,
                              child: ListView( children: [
                const LogoAuth(),
                const CoustomTiltelText(title: "Welcome Back"),
                const Custombodytext(
                    bodyText:
                        'Sign in with your email and password \nOR continue with social media'),
                SizedBox(height: 65.h),

                /// **Email Input Field**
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

                /// **Password Input Field**
                CustomTextFieldAuth(
                  obscureText:controller.isshowpassword,
                 icononTap: () {
                   controller.showPassword();
                 },
                  textHint: 'Enter your password',
                  iconField: Icons.lock_outlined,
                  labelText: "Password",
                  controller: controller.password,
                  validator: (val) {
                    return validInput(val!, 3, 30, "password");
                  },
                  isNum: false,
                ),

                /// **Forgot Password**
                Align(
                  alignment: Alignment.centerRight,
                  child: InkWell(
                    onTap: () {
                      Get.toNamed(AppRout.forgetpassWord);
                    },
                    child: const Text(
                      'Forgot Password?',
                      textAlign: TextAlign.end,
                    ),
                  ),
                ),
                SizedBox(height: 15.h),

                /// **Login Button**
                CustomLoginButton(
                  buttonName: "Sign in",
                  onPressed: () {
                    controller.login();
                  },
                ),
                SizedBox(height: 25.h),

                /// **Sign Up Navigation**
                TextSingUP(
                  textone: "Don't have an account?",
                  textwo: 'Sign Up',
                  onTap: () {
                    controller.goToSignUp();
                  },
                ),
              ],
                            ),
                          ),
          )),
      ),
    );
  }
}