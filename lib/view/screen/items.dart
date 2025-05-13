
import 'package:ecomars/controller/items/fav_controller.dart';
import 'package:ecomars/controller/items/items_controller.dart';
import 'package:ecomars/core/class/handlingdata.dart';
import 'package:ecomars/core/constant/routs.dart';
import 'package:ecomars/data/model/items.dart';
import 'package:ecomars/view/widget/customappbar.dart';
import 'package:ecomars/view/widget/items/CustomListItem.dart';
import 'package:ecomars/view/widget/items/listcategorieshome.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Items extends StatelessWidget {
  Items({super.key}) {
    Get.put(ItemsControllerImp());
  }

  @override
  Widget build(BuildContext context) {
   ItemsControllerImp controller =  Get.put(ItemsControllerImp());
    FavoriteController fav=Get.put(FavoriteController());
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(15),
        child:  ListView(children: [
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
                  const SizedBox(height: 20),
                  const ListCategoriesItems(),
                 GetBuilder<ItemsControllerImp>(
            builder: (controller) => HandlingDataView(
                statusRequest: controller.statusRequest,
                widget:!controller.isSearch? GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: controller.itemdata.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2, childAspectRatio: 0.7),
                      itemBuilder: (BuildContext context, index) {
                        print("${controller.itemdata[index]["itemId"]} = ${controller.itemdata[index]["fave"]}");
fav.isFavorite[controller.itemdata[index]["itemId"]] = controller.itemdata[index]["fave"];

                        return CustomListItems(
                         
                            itemsModel:
                                ItemsModel.fromJson(controller.itemdata[index]));
                      }
                      ):ListItemsSearch(listdatamodel: controller.listdata)
                      ,)
      )]))
      
    );
  }
}
class ListItemsSearch extends GetView<ItemsControllerImp> {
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
