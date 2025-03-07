import 'package:ecomars/controller/auth/LoginController.dart';
import 'package:ecomars/controller/auth/Singupcontroller.dart';
import 'package:ecomars/core/class/crud.dart';
import 'package:get/get.dart';

class MyBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SignUpControllerImp(), fenix: true);
    Get.lazyPut(() => LoginControllerImp(), fenix: true);
    Get.put(Crud());
  }
}