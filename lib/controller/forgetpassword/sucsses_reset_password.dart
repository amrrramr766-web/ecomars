import 'package:ecomars/core/constant/routs.dart';
import 'package:get/get.dart';

abstract class SucssesController {
  goToLoginPage();
}

class SucssesControllerimp extends SucssesController{
  @override
  goToLoginPage() {
    Get.offAllNamed(AppRout.login);
  }
  
}