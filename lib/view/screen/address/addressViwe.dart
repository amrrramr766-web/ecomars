import 'package:ecomars/core/constant/routs.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Addressviwe extends StatelessWidget {
  const Addressviwe({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Address"),
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        Get.toNamed(AppRout.Addaddress);
      },child: const Icon(Icons.add),),
      body: Container(
        child: ListView(
          children: const [],
        ),
      ),
    );
  }
}