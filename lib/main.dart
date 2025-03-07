import 'dart:io';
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
  HttpOverrides.global = MyHttpOverrides();
  await initialServices();
  runApp(const MyApp());
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port) => true;
  }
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
      title: 'Flutter Demo',
      locale: controler.language,
      initialBinding: MyBinding(),
      getPages: getPages,
      //routes: routes,
    );
  }
}


