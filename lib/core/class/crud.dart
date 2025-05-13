import 'dart:convert';
import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:ecomars/core/class/StatusRequest%20.dart';
import 'package:ecomars/core/functions/checkinternet.dart';
import 'package:http/io_client.dart';

class Crud {
  Future<Either<StatusRequest, Map>> postData(String linkurl, Map<String, String> data) async {
    if (await checkInternet()) {
      try {
        print("Making POST request to $linkurl with body: $data"); // Debug print

        // Create an HttpClient that bypasses SSL verification
        HttpClient httpClient = HttpClient()
          ..badCertificateCallback = (X509Certificate cert, String host, int port) => true;

        IOClient ioClient = IOClient(httpClient);

        var response = await ioClient.post(
          Uri.parse(linkurl),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(data),
        );

        print("Response status code: ${response.statusCode}"); // Debug print
        print("Response body: ${response.body}"); // Debug print

        if (response.statusCode == 200 || response.statusCode == 201) {
          Map responseBody = jsonDecode(response.body);
          return Right(responseBody);
        } else {
          return const Left(StatusRequest.serverfailure);
        }
      } catch (e) {
        print("Exception occurred: $e"); // Debug print
        return const Left(StatusRequest.serverfailure);
      }
    } else {
      return const Left(StatusRequest.offlinefailure);
    }
  }

  Future<Either<StatusRequest, Map>> getData(String linkurl) async {
    if (await checkInternet()) {
      try {
        HttpClient httpClient = HttpClient()
          ..badCertificateCallback = (X509Certificate cert, String host, int port) => true;

        IOClient ioClient = IOClient(httpClient);

        var uri = Uri.parse(linkurl);
        var response = await ioClient.get(
          uri,
          headers: {'Content-Type': 'application/json'},
        );

        if (response.statusCode == 200 || response.statusCode == 201) {
          Map responsebody = jsonDecode(response.body);
          return Right(responsebody);
        } else {
          return const Left(StatusRequest.serverfailure);
        }
      } catch (e) {
        return const Left(StatusRequest.serverfailure);
      }
    } else {
      return const Left(StatusRequest.offlinefailure);
    }
  }
}