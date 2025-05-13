import 'package:ecomars/controller/home/homecontroller.dart';
import 'package:ecomars/core/class/handlingdata.dart';
import 'package:ecomars/core/constant/routs.dart';
import 'package:ecomars/data/model/items.dart';
import 'package:ecomars/view/widget/customappbar.dart';
import 'package:ecomars/view/widget/home/customTitleHome.dart';
import 'package:ecomars/view/widget/home/customcarhome.dart';
import 'package:ecomars/view/widget/home/listcategorieshome.dart';
import 'package:ecomars/view/widget/home/listitemshome.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomeControllerImp());
    return GetBuilder<HomeControllerImp>(
        builder: (controller) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: ListView(
              children: [
                CustomAppBar(
                  mycontroller: controller.search!,
                  titleappbar: "Find Product",
                  // onPressedIcon: () {},
                  onPressedSearch: () {
                    controller.onSearchItems();
                  },
                  
                  onChanged: (val) {
                    controller.checkSearch(val);
                  },
                  onPressedIconfav: () {
                    Get.toNamed(AppRout.myfavorite);
                  },
                ),
                HandlingDataView(
                    statusRequest: controller.statusRequest,
                    widget: !controller.isSearch
                        ? const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomCardHome(
                                  title: "A summer surprise",
                                  body: "Cashback 20%"),
                              CustomTitleHome(title: "Categories"),
                              ListCategoriesHome(),
                              CustomTitleHome(title: "Product for you"),
                              ListItemsHome(), 
                                 CustomTitleHome(title: "Best Seilling"),
                              ListItemsHome(),
                            ],
                          )
                        : ListItemsSearch(listdatamodel: controller.listdata)
                        )

                // const CustomTitleHome(title: "Offer"),
                // const ListItemsHome()
              ],
            )));
  }
}

class ListItemsSearch extends GetView<HomeControllerImp> {
  final List<ItemsModel> listdatamodel;
  const ListItemsSearch({super.key, required this.listdatamodel});

  @override
  Widget build(BuildContext context) {
    if (listdatamodel.isEmpty) {
      return const Center(child: Text("No results found."));
    }

    return ListView.builder(
      itemCount: listdatamodel.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final item = listdatamodel[index];

        // Check if item properties are null before using them
        final itemName = item.itemName ?? 'Unknown Item';
        final categoryName = item.categoriesName ?? 'Unknown Category';
        final itemPrice = item.itemPrice?.toString() ?? '0.0';

        return InkWell(
          onTap: () {
            controller.goToPageProductDetails(item);
          },
          child: Card(
            margin: const EdgeInsets.symmetric(vertical: 10),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(child: Image.asset("lib/assets/images/logo.jpg")),
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          itemName,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(categoryName),
                        Text(
                          "\$$itemPrice",
                          style: const TextStyle(color: Colors.green),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
