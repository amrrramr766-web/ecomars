import 'package:ecomars/controller/auth/verify_singup_page_controller.dart';
import 'package:ecomars/controller/forgetpassword/verifyCodeControler.dart';
import 'package:ecomars/core/class/StatusRequest%20.dart';
import 'package:ecomars/core/class/handlingdata.dart';
import 'package:ecomars/core/constant/color.dart';
import 'package:ecomars/view/widget/auth/CustomLoginButton.dart';
import 'package:ecomars/view/widget/auth/customBodyText.dart';
import 'package:ecomars/view/widget/auth/customTitleauth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';



class VerifyCodeSignUp extends StatelessWidget {
  const VerifyCodeSignUp({super.key});
 @override
  Widget build(BuildContext context) {
    VerifyCodeSignUpControllerImp controller=Get.put(VerifyCodeSignUpControllerImp());
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('verification Code',style: Theme.of(context).textTheme.titleMedium,),  ),

      body:  Container(
        padding: const EdgeInsets.symmetric(vertical: 15,horizontal: 40).w,
        child: ListView(

          children:  [
            SizedBox(height: 40.h,),

            const CoustomTiltelText(title: "check Code"),

           const Custombodytext(bodyText: 'Enter your verifiction Code To Rest PassWord'),
            
             SizedBox(height:65.h,),

            
             
           OtpTextField(
        numberOfFields: 5,
        borderColor: const Color(0xFF512DA8),
        //set to true to show as box or false to show as dash
        showFieldAsBox: true, 
        //runs when a code is typed in
        onCodeChanged: (String code) {
            //handle validation or checks here           
        },
        //runs when every textfield is filled
        onSubmit: (String verificationCode){
                            controller.checkCode( verificationCode);

        }, // end onSubmit
    ),
            SizedBox(height: 25.h,),



          const CustomLoginButton(buttonName: "check email",),

            SizedBox(height: 25.h,),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

            const Text(' have an account ?',textAlign: TextAlign.end,),
            InkWell(
              onTap: ()
              {
              },
              child: Text('check email',textAlign: TextAlign.end,style: TextStyle(color: ColorApp.primaryColor),)),
              ],
            )

          ],
        ),
      ),
    );
}

}