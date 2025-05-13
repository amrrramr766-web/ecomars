
import 'package:ecomars/controller/items/ProductDetailsController%20.dart';
import 'package:ecomars/core/constant/color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TopProductPageDetails extends GetView<ProductDetailsControllerImp> {
  const TopProductPageDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 180,
          decoration:  const BoxDecoration(color: ColorApp.primaryColor),
        ),
        Positioned(
            top: 30.0,
            right: Get.width / 8,
            left: Get.width / 8,
            child: Hero(
              tag: "${controller.itemsModel.itemId}",
              child:  Image.asset("lib/assets/images/a2c28a02-b7de-46ed-b652-9c34f309ee47.jpg",
                width: 250,
                height: 250,
                fit: BoxFit.fill,
              ),
            ))
      ],
    );
  }
}