import 'package:ecomars/controller/test_controlaer.dart';
import 'package:ecomars/core/class/StatusRequest%20.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TestView extends StatelessWidget {
  const TestView({super.key});

  @override
  Widget build(BuildContext context) {
    TestController controller = Get.put(TestController());
    return Scaffold(
      appBar: AppBar(title: const Text("Title")),
      body: GetBuilder<TestController>(builder: (controller) {
        if (controller.statusRequest == StatusRequest.loading) {
          return const Center(
            child: CircularProgressIndicator(),  // Use a loading indicator
          );
        } else if (controller.statusRequest == StatusRequest.offlinefailure) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("No Internet Connection"),  // Informative message for offline status
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    controller.getData();  // Retry fetching data
                  },
                  child: const Text("Retry"),
                ),
              ],
            ),
          );
        } else if (controller.statusRequest == StatusRequest.serverfailure) {
          return const Center(child: Text("Server Failure"));
        } else {
          return ListView.builder(
            itemCount: controller.data.length,
            itemBuilder: (context, index) {
              return Text("${controller.data[index]}");  // Corrected to display each item
            },
          );
        }
      }),
    );
  }
}
