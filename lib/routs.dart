import 'package:ecomars/core/constant/routs.dart';
import 'package:ecomars/core/middleware/Mymiddleware.dart';
import 'package:ecomars/view/screen/auth/signup_screen.dart';
import 'package:ecomars/view/screen/auth/verify_signup_page.dart';
import 'package:ecomars/view/screen/forgetPassWord/ForgetPassWord.dart';
import 'package:ecomars/view/screen/auth/login_page.dart';
import 'package:ecomars/view/screen/forgetPassWord/resetPassword.dart';
import 'package:ecomars/view/screen/forgetPassWord/succsessResetPassword.dart';
import 'package:ecomars/view/screen/auth/succsess_SingUp.dart';
import 'package:ecomars/view/screen/forgetPassWord/verifyCode.dart';
import 'package:ecomars/view/screen/home.dart';
import 'package:ecomars/view/screen/language.dart';
import 'package:ecomars/view/screen/on_boarding.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';


 List<GetPage<dynamic>>? getPages = [
  GetPage(name: '/', page: () => const Language(),middlewares: [MyMiddleWare()]),
  //GetPage(name: '/', page: () =>   Test()),
  GetPage(name: AppRout.login, page: () => const Login()),
  GetPage(name: AppRout.home, page: () => const Home()),
  GetPage(name: AppRout.on_boarding, page: () => const OnBoarding()),
  GetPage(name: AppRout.singUp, page: () => const SignUpScreen()),
  GetPage(name: AppRout.forgetpassWord, page: () => const Forgetpassword()),
  GetPage(name: AppRout.VerfiyCode, page: () => const Verifycode()),
  GetPage(name: AppRout.VerfiyCodeSingup, page: () => const VerifyCodeSignUp()),
  GetPage(name: AppRout.reSetPaswword, page: () => const Resetpassword()),
  GetPage(name: AppRout.succsessResetPassword, page: () => const succsessResetPassword()),
  GetPage(name: AppRout.succsessSingUp, page: () => const succsessSingUp()),
];


