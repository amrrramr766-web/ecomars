import 'package:ecomars/core/class/crud.dart';
import 'package:ecomars/linkAPI.dart';

class cartData {
  Crud crud;
  cartData(this.crud);

  addToCart(String userId, String itemId) async {
    var response = await crud.postData(
        AppLink.cartadd, {"usersId": userId, "itemsId": itemId});

    if (response.fold((l) => l, (r) => r) == "Favorite already exists") {
      return "Already added";
    }

    return response.fold((l) => l, (r) => r);
  }

 deleteCart(String userId, String itemId) async {
  var response = await crud.postData(
      AppLink.cartdelete, {"usersId": userId, "itemsId": itemId});
  
  print("Response from removeFavorite: $response");
  
  return response.fold((l) => l, (r) => r);
}

GetCountCart(String userId, String itemId) async {
  var response = await crud.postData(
      AppLink.cartgetcountitems, {"usersId": userId, "itemsId": itemId});
  
  print("Response from removeFavorite: $response");
  
  return response.fold((l) => l, (r) => r);
}

viweCart(String userId ) async {
  var response = await crud.getData(
      "${AppLink.cartview}$userId ");
  
  print("Response from CART VIWE: $response");
  
  return response.fold((l) => l, (r) => r);
}

checkcoupon(var coupon ) async {
  var response = await crud.getData(
      AppLink.checkcoupon+coupon);
  
 
  
  return response.fold((l) => l, (r) => r);
}

}
