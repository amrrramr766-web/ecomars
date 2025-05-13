import 'package:ecomars/controller/home/homecontroller.dart';
import 'package:ecomars/core/class/StatusRequest%20.dart';
import 'package:ecomars/core/constant/routs.dart';
import 'package:ecomars/core/services/services.dart';
import 'package:ecomars/data/dataSorse/remote/home/itemdata.dart';
import 'package:ecomars/data/model/items.dart';
import 'package:flutter/cupertino.dart';

import 'package:get/get.dart';

abstract class ItemsController extends GetxController {
  intialData();
  changeCat(int val, int catval);
  getItems(int categoryid);
  goToPageProductDetails(ItemsModel itemsModel);
}

class ItemsControllerImp extends SearchMixController  {
  List categories = [];
  int? catid;
  int? selectedCat;

  ItemsData testData = ItemsData(Get.find());

  List itemdata = [];

  @override
  late StatusRequest statusRequest;

 MyServices myServices = Get.find();
  @override
  void onInit() {
    search = TextEditingController();
    intialData();
    super.onInit();
  }

  @override
  intialData() {
    categories = Get.arguments['categories'];
    selectedCat = Get.arguments['selectedcat'];
    catid = Get.arguments['categoryId'];
    getItems(catid!);
  }

  @override
  changeCat(val, catval) {
    selectedCat = val;
    catid = catval;
    getItems(catid!);
    update();
  }

@override
getItems(int categoryid) async {
    statusRequest = StatusRequest.loading;
    update();

    var response = await testData.getData(categoryid);
    print("=============================== Controller $response ");

    response.fold(
      (failure) {
        statusRequest = failure;
        Get.defaultDialog(
          title: "Error",
          middleText: "Failed to load data. Please check your internet connection.",
        );
      },
      (data) {
        if (data.isNotEmpty) {
          statusRequest = StatusRequest.success;
         
          itemdata.clear();
          itemdata.addAll(data["data"]); // ✅ Fixed
          print("========================================================================================= itemdata $itemdata");
        } else {
          statusRequest = StatusRequest.failure;
          Get.defaultDialog(
            title: "Warning",
            middleText: "No data found.",
          );
        }
      },
    );

    update();
}

 @override
  goToPageProductDetails(itemsModel) {
    Get.toNamed(AppRout.ProductDetails, arguments: {"itemsmodel": itemsModel});
  }

}