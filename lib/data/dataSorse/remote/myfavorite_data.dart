import 'package:dartz/dartz.dart';
import 'package:ecomars/core/class/StatusRequest%20.dart';
import 'package:ecomars/core/class/crud.dart';
import 'package:ecomars/core/services/services.dart';
import 'package:ecomars/linkAPI.dart';
import 'package:get/get.dart';

 MyServices services=Get.put(MyServices());
class MyfavoriteData {
  Crud crud;
  MyfavoriteData(this.crud);

 String? userId = services.sharedPreferences.getString("id");
  Future<Either<StatusRequest, dynamic>> getData() async {
    try {
      // Ensure proper URL formatting
      var response = await crud.getData("${AppLink.favoriteView}/$userId");

      return response.fold(
        (failure) {
          print("Failed to fetch data: $failure");
          return Left(failure);
        },
        (successData) {
          print("Successfully fetched data: $successData");
          return Right(successData);
        },
      );
    } catch (e) {
      print("An error occurred: $e");
      return const Left(StatusRequest.serverfailure);
    }
  }
  
  deletData(String id) async {
    var response = await crud.postData(AppLink.deletefromfavroite,{'favoriteId':id});
    return response.fold((l) => l, (r) => r);
  }
}
