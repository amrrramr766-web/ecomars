import 'package:dartz/dartz.dart';
import 'package:ecomars/core/class/StatusRequest%20.dart';
import 'package:ecomars/core/class/crud.dart';
import 'package:ecomars/linkAPI.dart';

class CheckemailData {
  Crud crud;

  CheckemailData(this.crud);

  Future<Either<StatusRequest, dynamic>> postdata( String email) async {
    var response = await crud.postData(AppLink.checkEmail, {
      
      "email": email,
      
    });
    return response.fold((l) => Left(l), (r) => Right(r));
  }
}