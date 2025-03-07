import 'package:ecomars/controller/forgetpassword/ForgetPassWordController.dart';
import 'package:ecomars/core/class/StatusRequest%20.dart';
import 'package:ecomars/core/class/handlingdata.dart';
import 'package:ecomars/core/functions/validinput.dart';
import 'package:ecomars/view/widget/auth/CustomLoginButton.dart';
import 'package:ecomars/view/widget/auth/customBodyText.dart';
import 'package:ecomars/view/widget/auth/customTextFildAuth.dart';
import 'package:ecomars/view/widget/auth/customTitleauth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class Forgetpassword extends StatelessWidget {
  const Forgetpassword({super.key});

  @override
  Widget build(BuildContext context) {
      Get.put(ForgetpasswordcontrollerImp());
    StatusRequest statusRequest1 = StatusRequest.none;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Forget Page',style: Theme.of(context).textTheme.titleMedium,),  ),

      body:  
          GetBuilder<ForgetpasswordcontrollerImp>(
            builder: (controller) => HandlingDataRequest(
                statusRequest: controller.statusRequest=statusRequest1,
                widget: Container(
        padding: const EdgeInsets.symmetric(vertical: 15,horizontal: 40).w,
        child: ListView(

          children:  [
            SizedBox(height: 40.h,),

            const CoustomTiltelText(title: "check email"),

           const Custombodytext(bodyText: 'Please Enter your Email Address To Resive A Verification Code'),
            
             SizedBox(height:65.h,),

            
             
          CustomTextFieldAuth(
              textHint:'Enter your Email',
              iconField: Icons.email_outlined,
              labelText: "Label",
             controller: controller.email,
              validator: (val) {
                        return validInput(val!, 3, 40, "email");
                      },
                      isNum: false,
            ),

            SizedBox(height: 25.h,),



           CustomLoginButton(buttonName: "check email",
           onPressed: () {
             controller.checkemail();
           },),

            SizedBox(height: 25.h,),
            
            

          ],
        ),
      ),
          ),
      ),
    );
}
}