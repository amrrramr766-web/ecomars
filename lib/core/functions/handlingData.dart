import 'package:ecomars/core/class/StatusRequest%20.dart';

 handelingData( response) {
  if (response is StatusRequest) {
    return response;
  } else if (response != null && response is Map && response.containsKey('status')) {
    return StatusRequest.success;
  } else {
    return StatusRequest.failure;
  }
}