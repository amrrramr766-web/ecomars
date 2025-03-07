import 'package:ecomars/core/constant/routs.dart';
import 'package:get/get.dart';

abstract class SucssesSingupController {
  goToLoginPage();
}

class SucssesSingupControllerimp extends SucssesSingupController{
  @override
  goToLoginPage() {
    Get.offAllNamed(AppRout.login);
  }
  
}