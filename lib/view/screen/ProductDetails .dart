import 'package:ecomars/controller/items/ProductDetailsController%20.dart';
import 'package:ecomars/core/class/handlingdata.dart';
import 'package:ecomars/core/constant/color.dart';
import 'package:ecomars/core/constant/routs.dart';
import 'package:ecomars/core/functions/translateData.dart';
import 'package:ecomars/view/widget/prodactditail/PriceAndCountItems%20.dart';
import 'package:ecomars/view/widget/prodactditail/SubitemsList%20.dart';
import 'package:ecomars/view/widget/prodactditail/TopProductPageDetails%20.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductDetails extends StatelessWidget {
  const ProductDetails({super.key});

  @override
  Widget build(BuildContext context) {
    ProductDetailsControllerImp controller =
        Get.put(ProductDetailsControllerImp());
    return Scaffold(
        bottomNavigationBar: Container(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            height: 40,
            child: MaterialButton(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                color: ColorApp.primaryColor,
                onPressed: () {
                  Get.toNamed(AppRout.cart);
                },
                child: const Text(
                  "Go To Cart",
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ))),
        body:  GetBuilder<ProductDetailsControllerImp>(
            builder: (controller) => HandlingDataView(
                statusRequest: controller.statusRequest,
                widget:ListView(children: [
          const TopProductPageDetails(),
          const SizedBox(
            height: 100,
          ),
          Container(
            padding: const EdgeInsets.all(20),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text("${translateDatabase(controller.itemsModel.itemNameAr, controller.itemsModel.itemName)}",
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: ColorApp.fourthColor,
                      )),
              const SizedBox(height: 10),
              PriceAndCountItems(
                  onAdd: () {
                    controller.add();
                    print("add");
                  }, onRemove: () {
                     controller.remove();

                  }, price: controller.itemsModel.itemPrice.toString(), count:  "${controller.countitems}"),
              const SizedBox(height: 10),
              Text(
                  "${controller.itemsModel.itemDescription}+${controller.itemsModel.itemDescription}${controller.itemsModel.itemDescription}${controller.itemsModel.itemDescription} ${controller.itemsModel.itemDescription}${controller.itemsModel.itemDescription}",
                  style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 10),
              Text("Color",
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: ColorApp.fourthColor,
                      )),
              const SizedBox(height: 10),
              const SubitemsList()
            ]),
          )
        ]))
        
        ));
  }
}