// ignore_for_file: prefer_const_constructors 

import 'package:ecomars/controller/cartController.dart';
import 'package:ecomars/core/class/handlingdata.dart';
import 'package:ecomars/view/widget/cart/appbarcart.dart';
import 'package:ecomars/view/widget/cart/custom_bottom_navgation.dart';
import 'package:ecomars/view/widget/cart/customitemscartlist.dart';
import 'package:ecomars/view/widget/cart/topcardcart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Cart extends StatelessWidget {
  const Cart({super.key});

  @override
  Widget build(BuildContext context) {
    CartController cartController = Get.put(CartController());
    return Scaffold(
        bottomNavigationBar: GetBuilder<CartController>(
            builder: (controller) => BottomNavgationBarCart(
                shipping: "10",
                controllercoupon: controller.controllercoupon!,
                onApplyCoupon: () {
                  controller.checkcoupon();
                },
                price: "${cartController.priceorders}",
                discount: "${controller.discountcoupon}%",
                totalprice: "${controller.getTotalPrice()}")),
        body: GetBuilder<CartController>(
            builder: ((controller) => HandlingDataView(
                statusRequest: controller.statusRequest,
                widget: ListView(
                  children: [
                    TopAppbarCart(
                      title: 'My Cart',
                    ),
                    SizedBox(height: 10),
                    TopCardCart(
                        message:
                            "You Have ${cartController.totalcountitems} Items in Your List"),
                    Container(
                      padding: EdgeInsets.all(10),
                      child: Column(
                        children: [
                          ...List.generate(
                            cartController.data.length,
                            (index) => CustomItemsCartList(
                                onAdd: () async {
                                  await cartController
                                      .add(cartController.data[index].itemId.toString());
                                  cartController.refreshPage();
                                },
                                onRemove: () async {
                                  await cartController.delete(
                                      cartController.data[index].itemId.toString());
                                  cartController.refreshPage();
                                },
                                imagename:
                                    "${cartController.data[index].itemImage}",
                                name: "${cartController.data[index].itemName}",
                                price:
                                    "${cartController.data[index].itemPrice} \$",
                                count:
                                    "${cartController.data[index].countItems}"),
                          )
                        ],
                      ),
                    )
                  ],
                )))));
  }
}