
import 'package:ecomars/core/class/StatusRequest%20.dart';
import 'package:ecomars/core/functions/handlingData.dart';
import 'package:ecomars/core/services/services.dart';
import 'package:ecomars/data/dataSorse/remote/faveorite.dart';
import 'package:get/get.dart';

import 'package:flutter/material.dart';

class FavoriteController extends GetxController {
  FavoriteData favoriteData = FavoriteData(Get.find());

  List data = [];

  late StatusRequest statusRequest;

  MyServices myServices = Get.find();

  Map isFavorite = {};

//  key => id items
//  Value => 1 OR 0

  setFavorite(id, val) {
    isFavorite[id] = val;
    update();
  }

  addFavorite(String itemsid) async {
  if (isFavorite[itemsid] == 1) {
    Get.rawSnackbar(
        title: "تنبيه",
        messageText: const Text("المنتج مضاف بالفعل إلى المفضلة"));
    return; // Prevent redundant API call
  }

  data.clear();
  statusRequest = StatusRequest.loading;
  var response = await favoriteData.addFavorite(
      myServices.sharedPreferences.getString("id")!, itemsid);
  print("=============================== Controller $response ");
  statusRequest = handelingData(response);

  if (StatusRequest.success == statusRequest) {
    if (response['status'] == "success") {
      Get.rawSnackbar(
          title: "اشعار",
          messageText: const Text("تم اضافة المنتج إلى المفضلة "));
      setFavorite(itemsid, 1); // Mark item as favorite
    } else if (response == "Favorite already exists") {
      Get.rawSnackbar(
          title: "تنبيه",
          messageText: const Text("المنتج مضاف بالفعل إلى المفضلة"));
    } else {
      statusRequest = StatusRequest.failure;
    }
  }
}


 removeFavorite(String itemsid) async {
  if (isFavorite[itemsid] == 0) {
    Get.rawSnackbar(
        title: "تنبيه",
        messageText: const Text("المنتج غير موجود في المفضلة"));
    return; // Prevent unnecessary API call
  }

  data.clear();
  statusRequest = StatusRequest.loading;
  var response = await favoriteData.removeFavorite(
      myServices.sharedPreferences.getString("id")!, itemsid);
  print("=============================== Controller $response ");
  statusRequest = handelingData(response);

  if (StatusRequest.success == statusRequest) {
    if (response['status'] == "success") {
      Get.rawSnackbar(
          title: "اشعار",
          messageText: const Text("تم حذف المنتج من المفضلة "));
      setFavorite(itemsid, 0); // Mark item as not favorite
    } else {
      statusRequest = StatusRequest.failure;
    }
  }
}

}