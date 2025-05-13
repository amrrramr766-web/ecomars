import 'package:ecomars/controller/home/homecontroller.dart';
import 'package:ecomars/core/class/StatusRequest%20.dart';
import 'package:ecomars/core/services/services.dart';
import 'package:ecomars/data/dataSorse/remote/myfavorite_data.dart';
import 'package:ecomars/data/model/favoriteM.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class MyFavoriteController extends SearchMixController {
  MyfavoriteData favoriteData = MyfavoriteData(Get.find());

  List<favoriteM> data = [];

  @override
  late StatusRequest statusRequest;

  MyServices myServices = Get.find();

//  key => id items
//  Value => 1 OR 0
 @override
  void onInit() {
     search = TextEditingController();
    getData();
    super.onInit();
  }
  getData() async {
    data.clear();
    statusRequest = StatusRequest.loading;
    var response = await favoriteData.getData();

    // Handle the Either response (success or failure)
    response.fold(
      (failure) {
        // Handle the failure case (e.g., StatusRequest.failure)
        statusRequest = failure;
        update();
      },
      (success) {
        // Handle the success case
        print("=============================== Controller $success");
        statusRequest = StatusRequest.success;
        if (success['status'] == "success") {
          List responsedata = success['data'];
          data.addAll(responsedata.map((e) => favoriteM.fromJson(e))); // Corrected mapping
          print("data");
          print(data);
        } else {
          statusRequest = StatusRequest.failure;
        }
        update();
      },
    );
  }


   deleteFromFavorite(String favoriteid) async {
 
    var response = await favoriteData.deletData(favoriteid);
    
    // Assuming the response is a map with a "status" field to check if deletion was successful
 
      // Remove the item from the local data list if deletion was successful
      //getData();
     data.removeWhere((item) => item.favoriteId.toString() == favoriteid);
    //  data=getData() ;
          update();  // Trigger a UI update to reflect the changes
   
  
  }



 @override
  goToPageProductDetails(itemsModel) {
    Get.toNamed("ProductDetails", arguments: {"itemsmodel": itemsModel});
  }







 
}
