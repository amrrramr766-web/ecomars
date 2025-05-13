import 'package:ecomars/core/class/StatusRequest%20.dart';
import 'package:ecomars/core/functions/handlingData.dart';
import 'package:ecomars/core/services/services.dart';
import 'package:ecomars/data/dataSorse/remote/cart.dart';
import 'package:ecomars/data/model/CouponModel.dart';
import 'package:ecomars/data/model/cartModel.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartController extends GetxController {
   TextEditingController? controllercoupon;
  cartData cartdata = cartData(Get.find());
   int? discountcoupon = 0;
  String? couponname;


  late StatusRequest statusRequest;

  CouponModel? couponModel;

  MyServices myServices = Get.find();

  List<CARTMODEL> data = [];

  double priceorders = 0.0;

  int totalcountitems = 0;

  add(String itemsid) async {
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

  delete(String itemsid) async {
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

 checkcoupon() async {
    statusRequest = StatusRequest.loading;
    update();

    var response = await cartdata.checkcoupon(controllercoupon!.text);
    print("=============================== Controller $response ");
    statusRequest = handelingData(response);
    print("=============================== Controller $statusRequest ");
    if (StatusRequest.success == statusRequest) {
      // Start backend
      if (response['status'] == "Coupon applied successfully") {
        Map<String, dynamic> datacoupon = response['coupon'];
        couponModel = CouponModel.fromJson(datacoupon);
        discountcoupon = couponModel!.couponDiscount!;
        couponname = couponModel!.couponName ; 
      } else {
        discountcoupon = 0 ; 
        couponname = null ; 

      }
      // End
    }
        statusRequest = StatusRequest.none;
    update();
  }


  resetVarCart() {
    totalcountitems = 0;
    priceorders = 0.0;
    data.clear();
  }

  refreshPage() {
    resetVarCart();
    view();
  }

 getTotalPrice(){
   return (priceorders - priceorders * discountcoupon! / 100 )   ; 
  }

view() async {
  statusRequest = StatusRequest.loading;
  update();

  // Fetch the cart data using the service
  var response = await cartdata.viweCart(myServices.sharedPreferences.getString("id")!);
  print("=============================== Controller $response ");

  // Handle response status
  statusRequest = handelingData(response);

  if (StatusRequest.success == statusRequest) {
    // Handle backend success response
    if (response['status'] == "success") {
      if (response['data']['items'] != null) {
        List dataresponse = response['data']['items'];
        Map dataresponsecountprice = response['data']['summary'];

        // Clear any previous data in the list
        data.clear();

        // Map the response items to CartModel and add to the data list
        data.addAll(dataresponse.map((e) => CARTMODEL.fromJson(e)));

        // Directly use the values instead of parsing if they are numbers
        totalcountitems = dataresponsecountprice['totalItems'] ?? 0;
        priceorders = dataresponsecountprice['totalPrice'] ?? 0.0;

        // Debugging: Print parsed values
        print("Total Items: $totalcountitems");
        print("Total Price: $priceorders");

        // Print the total price and count of items
        print(priceorders);
        print("Total count of items in cart: $totalcountitems");      
      }
    } else {
      // In case the backend response was not successful
      statusRequest = StatusRequest.failure;
    }
  }

  // Update the view after processing
  update();
}


  @override
  void onInit() {
        controllercoupon = TextEditingController();
    view();
    super.onInit();
  }

}