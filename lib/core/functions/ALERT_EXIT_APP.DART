import 'dart:io';
import 'package:flutter/material.dart';
import 'package:ecomars/core/constants/color_app.dart';
import 'package:get/get.dart';

Future<bool> alertExitApp() async {
  final result = await Get.defaultDialog(
    title: "Exit App",
    titleStyle: TextStyle(
      fontWeight: FontWeight.bold,
    ),
    middleText: "Do you want to exit the application?",
    actions: [
      ElevatedButton(
        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.all(ColorApp.primaryColor),
        ),
        onPressed: () {
          exit(0);
        },
        child: const Text("Confirm"),
      ),
      ElevatedButton(
        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.all(ColorApp.primaryColor),
        ),
        onPressed: () {
          Get.back(result: false);
        },
        child: const Text("Cancel"),
      )
    ],
    barrierDismissible: false,
  );
  
  return result ?? false;
}