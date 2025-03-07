import 'package:ecomars/core/class/crud.dart';
import 'package:ecomars/linkAPI.dart';

class TestData {
  Crud crud;

  TestData(this.crud);

  getData() async {
    var response = await crud.postData(AppLink.ok,{});
    return response.fold((l) => l, (r) => r);
  }
}