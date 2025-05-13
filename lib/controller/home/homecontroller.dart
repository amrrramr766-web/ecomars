import 'package:ecomars/core/class/StatusRequest%20.dart';
import 'package:ecomars/core/constant/routs.dart';
import 'package:ecomars/core/functions/handlingData.dart';
import 'package:ecomars/core/services/services.dart';
import 'package:ecomars/data/dataSorse/remote/home/homecatragory.dart';
import 'package:ecomars/data/model/items.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

abstract class HomeController extends SearchMixController  {
  initialData();
  getdata();
  goToItems(List categories,int selectedcat,int categoryid);
}

class HomeControllerImp extends HomeController {
  MyServices myServices = Get.find();

  String? username;
  String? id;
  String? lang;
  @override
  TextEditingController? search;

  @override
  bool isSearch=false;

  @override
  HomeCatagoryData homedata = HomeCatagoryData(Get.find());

  List categories = [];
  List items = [];

  @override
  StatusRequest statusRequest = StatusRequest.none; // ✅ Fixed

chechSearch(String val) {
  if (val.isEmpty) {
    isSearch = false;
  } else {
    isSearch = true;
  }
  update();
}

  onSearch(){
    if(isSearch==false){
    isSearch=true;
    }else{
      isSearch=false;
    }

    update();
  }

  @override
  initialData() {
     lang = myServices.sharedPreferences.getString("lang");
    username = myServices.sharedPreferences.getString("username");
    id = myServices.sharedPreferences.getString("id");
  }

  @override
  void onInit() {
    search=TextEditingController();
    initialData();
    getdata(); // ✅ Calling data function correctly
    super.onInit();
  }

  @override
  getdata() async {
    statusRequest = StatusRequest.loading;
    update();

    var response = await homedata.getData();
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
          categories.clear();
          categories.addAll(data["categories"]); // ✅ Correct
          items.clear();
          items.addAll(data["items"]); // ✅ Fixed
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
   goToItems(categories, selectedCat,categoryid) {
    Get.toNamed(AppRout.ItemsScreen,
        arguments: {"categories": categories,
         "selectedcat": selectedCat,
          "categoryId": categoryid
         });
  }

   goToPageProductDetails(itemsModel) {
    Get.toNamed(AppRout.ProductDetails, arguments: {"itemsmodel": itemsModel});
  }
}


  class SearchMixController extends GetxController {
  List<ItemsModel> listdata = [];

  late StatusRequest statusRequest;
  HomeCatagoryData homedata = HomeCatagoryData(Get.find());

  searchData() async {
    statusRequest = StatusRequest.loading;
    var response = await homedata.searchData(search!.text);
    print("=============================== Controller $response ");
    statusRequest = handelingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        listdata.clear();
        List responsedata = response['data'];
        listdata.addAll(responsedata.map((e) => ItemsModel.fromJson(e)));
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  bool isSearch = false;
  TextEditingController? search;
  checkSearch(val) {
    if (val == "") {
      statusRequest = StatusRequest.none;
      isSearch = false;
    }
    update();
  }

  onSearchItems() {
    isSearch = true;
    searchData();
    update();
  }
}

