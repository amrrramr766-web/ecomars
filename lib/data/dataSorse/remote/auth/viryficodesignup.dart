import 'package:dartz/dartz.dart';
import 'package:ecomars/core/class/StatusRequest%20.dart';
import 'package:ecomars/core/class/crud.dart';
import 'package:ecomars/linkAPI.dart';

class VerfiyCodeSignUpData {
  Crud crud;

  VerfiyCodeSignUpData(this.crud);

  Future<Either<StatusRequest, dynamic>> postdata( String email, String verficode) async {
    var response = await crud.postData(AppLink.verifycodessignup, {
      "verficode": verficode,
      "email": email,
      
    });
    return response.fold((l) => Left(l), (r) => Right(r));
  }
}