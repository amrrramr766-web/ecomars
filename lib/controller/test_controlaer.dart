import 'package:ecomars/core/class/StatusRequest%20.dart';
import 'package:ecomars/core/functions/handlingData.dart';
import 'package:ecomars/data/dataSorse/remote/test_data.dart';
import 'package:get/get.dart';

class TestController extends GetxController {
  final TestData testData = TestData(Get.find());
  List data = [];
  StatusRequest statusRequest = StatusRequest.loading; // Default initialization

  getData() async {
    statusRequest = StatusRequest.loading;
    update(); // Update the UI for loading state

    var response = await testData.getData();
    print("=============================== Controller $response ");
    
    // Make sure the response is in the expected format (List)
    if (response is List) {
      // Handle the list case
      statusRequest = handelingData(response); // Assuming this function handles response status
      if (statusRequest == StatusRequest.success) {
        // Now we check if the 'status' key exists and process the data
        if (response.isNotEmpty && response[0] is Map) {
          data.clear(); // Clear previous data before adding new data
          data.addAll(response); // Add all the new data
        } else {
          statusRequest = StatusRequest.failure;
        }
      }
    } else {
      // Handle the error when the response is not a List
      print("Error: Response is not a List.");
      statusRequest = StatusRequest.failure;
    }

    update(); // Update the UI after response handling
  }

  @override
  void onInit() {
    super.onInit();
    getData(); // Fetch data on initialization
  }
}
