import 'package:ecomars/core/localization/changelocal.dart';
import 'package:ecomars/core/localization/translation.dart';
import 'package:ecomars/core/services/services.dart';
import 'package:ecomars/routs.dart';
import 'package:ecomars/view/binding.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';




void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await initialServices();
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return const EMarket();
      },
    );
  }
}

class EMarket extends StatelessWidget {
  const EMarket({super.key});

  @override
  Widget build(BuildContext context) {
    // Ensure LocalController is initialized before use
    LocalController controler = Get.put(LocalController());

    return GetMaterialApp(
      theme: controler.appTheme,
      translations: MyTranslation(),
      debugShowCheckedModeBanner: false,
      title: 'Ecommerce Course',
      locale: controler.language,
      initialBinding: MyBinding(),
      getPages: routes,
      //routes: routes,
    );
  }
}


