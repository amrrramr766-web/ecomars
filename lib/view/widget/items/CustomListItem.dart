import 'package:ecomars/controller/items/fav_controller.dart';
import 'package:ecomars/controller/items/items_controller.dart';
import 'package:ecomars/core/constant/color.dart';
import 'package:ecomars/core/functions/translateData.dart';
import 'package:ecomars/data/model/items.dart';

import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class CustomListItems extends GetView<ItemsControllerImp> {
  final ItemsModel itemsModel;
  const CustomListItems( {super.key, required this.itemsModel});

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: () {
          controller.goToPageProductDetails(itemsModel);
        },
        child: Card(
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Hero(
                        tag: "${itemsModel.itemId}",
                        child:Image.asset(
                          "lib/assets/images/a2c28a02-b7de-46ed-b652-9c34f309ee47.jpg",
                          height: 100,
                          fit: BoxFit.fill,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                          translateDatabase(
                              itemsModel.itemNameAr, itemsModel.itemName),
                          style: const TextStyle(
                              color: ColorApp.blackColor,
                              fontSize: 16,
                              fontWeight: FontWeight.bold)),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("Rating 3.5 ", textAlign: TextAlign.center),
                          Container(
                            alignment: Alignment.bottomCenter,
                            height: 22,
                            child: Row(
                              children: [
                                ...List.generate(
                                    5,
                                    (index) => const Icon(
                                          Icons.star,
                                          size: 15,
                                        ))
                              ],
                            ),
                          )
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("${itemsModel.itemdisPrice} \$",
                              style: const TextStyle(
                                  color: ColorApp.primaryColor,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: "sans")),
                          GetBuilder<FavoriteController>(
                              builder: (controller) => IconButton(
                                  onPressed: () {
                                    if (controller.isFavorite[itemsModel.itemId] ==
                                        "1") {
                                      controller.setFavorite(
                                          itemsModel.itemId, "0");
                                      controller
                                          .removeFavorite(itemsModel.itemId.toString());
                                    } else {
                                      controller.setFavorite(
                                          itemsModel.itemId, "1");
                                      controller.addFavorite(itemsModel.itemId.toString());
                                    }
                                  },
                                  icon: Icon(
                                    controller.isFavorite[itemsModel.itemId] == "1"
                                        ? Icons.favorite
                                        : Icons.favorite_border_outlined,
                                    color: ColorApp.primaryColor,
                                  )))
                        ],
                      )
                    ]),
              ),
           if (itemsModel.itemDiscount != 0)   Positioned(
                top: 4,
                left: 4,
                child: Image.asset("lib/assets/images/20662.jpg", width: 40,))
            ],
          ),
        ));
  }
}





