import 'package:ecomars/core/class/StatusRequest%20.dart';
import 'package:ecomars/core/functions/handlingData.dart';
import 'package:ecomars/core/services/services.dart';
import 'package:ecomars/data/dataSorse/remote/cart.dart';
import 'package:ecomars/data/model/items.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class ProductDetailsController extends GetxController {}

class ProductDetailsControllerImp extends ProductDetailsController {
  // CartController cartController = Get.put(CartController());

  late ItemsModel itemsModel;

  cartData cartdata = cartData(Get.find());

  late StatusRequest statusRequest;

  MyServices myServices = Get.find();

  int countitems = 0;

  intialData() async {
    statusRequest = StatusRequest.loading;
    itemsModel = Get.arguments['itemsmodel'];
    countitems = await getCountItems(itemsModel.itemId.toString()!);
    statusRequest = StatusRequest.success;
    update();
  }

 getCountItems(String itemsid) async {
  statusRequest = StatusRequest.loading;
  var response = await cartdata.GetCountCart(
      myServices.sharedPreferences.getString("id")!, itemsid);
  print("=============================== Controller $response ");
  statusRequest = handelingData(response);

  if (StatusRequest.success == statusRequest) {
    if (response['status'] == "success") {
      // Handle both int and String types for response['data']
      countitems = response['data'] is int
          ? response['data']
          : int.tryParse(response['data'].toString()) ?? 0;

      print("==================================");
      print("$countitems");
      return countitems;
    } else {
      statusRequest = StatusRequest.failure;
    }
  }

  // Return 0 if the response is invalid or failed
  return 0;
}

  addItems(String itemsid) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await cartdata.addToCart(
        myServices.sharedPreferences.getString("id")!, itemsid);
    print("=============================== Controller $response ");
    statusRequest = handelingData(response);
    if (StatusRequest.success == statusRequest) {
      // Start backend
      if (response['status'] == "success") {
        Get.rawSnackbar(
            title: "اشعار",
            messageText: const Text("تم اضافة المنتج الى السلة "));
        // data.addAll(response['data']);
      } else {
        statusRequest = StatusRequest.failure;
      }
      // End
    }
    update();
  }

  deleteitems(String itemsid) async {
    statusRequest = StatusRequest.loading;
    update();

    var response = await cartdata.deleteCart(
        myServices.sharedPreferences.getString("id")!, itemsid);
    print("=============================== Controller $response ");
    statusRequest = handelingData(response);
    if (StatusRequest.success == statusRequest) {
      // Start backend
      if (response['status'] == "success") {
        Get.rawSnackbar(
            title: "اشعار",
            messageText: const Text("تم ازالة المنتج من السلة "));
        // data.addAll(response['data']);
      } else {
        statusRequest = StatusRequest.failure;
      }
      // End
    }
    update();
  }

  List subitems = [
    {"name": "red", "id": 1, "active": '0'},
    {"name": "yallow", "id": 2, "active": '0'},
    {"name": "black", "id": 3, "active": '1'}
  ];

  add() {
    addItems(itemsModel.itemId.toString()!);
    countitems++;
    update();
  }

  remove() {
    if (countitems > 0) {
      deleteitems(itemsModel.itemId.toString()!);
      countitems--;
      update();
    }
  }

  @override
  void onInit() {
    intialData();
    super.onInit();
  }
}