import 'package:dartz/dartz.dart';
import 'package:ecomars/core/class/StatusRequest%20.dart';
import 'package:ecomars/core/class/crud.dart';
import 'package:ecomars/linkAPI.dart';

class HomeCatagoryData {
  Crud crud;
  HomeCatagoryData(this.crud);

 Future<Either<StatusRequest, Map<String, dynamic>>> getData() async {
  var response = await crud.getData(AppLink.homepage);

  return response.fold(
    (l) => Left(l), // Return StatusRequest on failure
    (r) {
      if (r is Map<String, dynamic> && r.containsKey("categories")) {
        return Right({
          "categories": r["categories"] ?? [], 
          "items": r["items"] ?? []
        });
      }
      return const Left(StatusRequest.failure);
    },
  );
}

 searchData(String keyword) async {
    var response = await crud.getData("${AppLink.searchitems}?keyword=$keyword");
    return response.fold((l) => l, (r) => r);

}

}