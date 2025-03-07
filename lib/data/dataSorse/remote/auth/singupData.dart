import 'package:dartz/dartz.dart';
import 'package:ecomars/core/class/StatusRequest%20.dart';
import 'package:ecomars/core/class/crud.dart';
import 'package:ecomars/linkAPI.dart';

class SignUpData {
  Crud crud;

  SignUpData(this.crud);

  Future<Either<StatusRequest, dynamic>> postdata(String name, String email, String password, String phone) async {
    var response = await crud.postData(AppLink.SingUp, {
      "name": name,
      "email": email,
      "password": password,
      "phone": phone,
    });
    return response.fold((l) => Left(l), (r) => Right(r));
  }
}

