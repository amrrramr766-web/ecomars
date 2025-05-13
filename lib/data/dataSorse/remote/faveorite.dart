import 'package:ecomars/core/class/crud.dart';
import 'package:ecomars/linkAPI.dart';

class FavoriteData {
  Crud crud;
  FavoriteData(this.crud);

  addFavorite(String userId, String itemId) async {
    var response = await crud.postData(
        AppLink.favoriteAdd, {"userId": userId, "itemId": itemId});

    if (response.fold((l) => l, (r) => r) == "Favorite already exists") {
      return "Already added";
    }

    return response.fold((l) => l, (r) => r);
  }

 removeFavorite(String userId, String itemId) async {
  var response = await crud.postData(
      AppLink.deletefromfavroite, {"userId": userId, "itemId": itemId});
  
  print("Response from removeFavorite: $response");
  
  return response.fold((l) => l, (r) => r);
}

}
