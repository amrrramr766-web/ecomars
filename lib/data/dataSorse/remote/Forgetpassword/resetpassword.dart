import 'package:dartz/dartz.dart';
import 'package:ecomars/core/class/StatusRequest%20.dart';
import 'package:ecomars/core/class/crud.dart';
import 'package:ecomars/linkAPI.dart';

class ResetpasswordData {
  Crud crud;

  ResetpasswordData(this.crud);

  Future<Either<StatusRequest, dynamic>> postdata(String email, String password) async {
    var response = await crud.postData(AppLink.resetPassword, {
      "email": email,
      "password": password,
    });
    return response.fold((l) => Left(l), (r) => Right(r));
  }
}

