import 'package:ecomars/controller/forgetpassword/sucsses_reset_password.dart';
import 'package:ecomars/core/constant/color.dart';
import 'package:ecomars/view/widget/auth/CustomLoginButton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class succsessResetPassword extends StatelessWidget {
  const succsessResetPassword({super.key});
  

  @override
  Widget build(BuildContext context) {
    SucssesControllerimp controller=Get.put(SucssesControllerimp());
    return Scaffold(
      appBar: AppBar(
        title: const Text("sucsses reset password"),
        titleTextStyle: Theme.of(context).textTheme.titleLarge!.copyWith(color: ColorApp.textColor),
        centerTitle: true,
      ),

      body: Center(
        child: Container(
          padding: const EdgeInsets.all(15).w,
        
          child: Column(
            children: [
              Icon(Icons.check_circle_outline,size: 200.sp,color: ColorApp.primaryColor,),
              const Text('Your ResetPassword porsses is scusses '),
              const Spacer(),

              CustomLoginButton(buttonName: 'go to login', onPressed: () {
                controller.goToLoginPage();
              },),
              SizedBox(height: 30.h,)
            ],
          ),
          
        ),
      ),
    );
  }
}