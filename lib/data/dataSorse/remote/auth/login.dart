import 'package:dartz/dartz.dart';
import 'package:ecomars/core/class/StatusRequest%20.dart';
import 'package:ecomars/core/class/crud.dart';
import 'package:ecomars/linkAPI.dart';

class LoginData {
  Crud crud;

  LoginData(this.crud);

  Future<Either<StatusRequest, dynamic>> postdata(String email, String password) async {
    print("Sending login request to: ${AppLink.login}"); // Debug print
    print("Request body: {email: $email, password: $password}"); // Debug print

    var response = await crud.postData(AppLink.login, {
      "email": email,
      "password": password,
    });

    print("Response received: $response"); // Debug print

    return response.fold((l) {
      print("Request failed with status: $l"); // Debug print
      return Left(l);
    }, (r) {
      print("Request succeeded with response: $r"); // Debug print
      return Right(r);
    });
  }
}