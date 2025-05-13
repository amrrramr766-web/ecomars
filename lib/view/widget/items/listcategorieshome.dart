import 'package:ecomars/controller/items/items_controller.dart';
import 'package:ecomars/core/constant/color.dart';
import 'package:ecomars/core/functions/translateData.dart';
import 'package:ecomars/data/model/categories.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ListCategoriesItems extends GetView<ItemsControllerImp> {
  const ListCategoriesItems({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.separated(
        separatorBuilder: (context, index) => const SizedBox(width: 10),
        itemCount: controller.categories.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return CategoriesM(
            i: index,
            categoriesModel: Categories.fromJson(controller.categories[index]),
          );
        },
      ),
    );
  }
}

class CategoriesM extends GetView<ItemsControllerImp> {
  final Categories categoriesModel; // Ensure consistency
  final int i; // Make index required

  const CategoriesM({super.key, required this.categoriesModel, required this.i});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        controller.changeCat(i , categoriesModel.id!);
      },
      child: Column(
        children: [
          GetBuilder<ItemsControllerImp>(
            builder: (controller) => Container(
              padding: const EdgeInsets.only(right: 10, left: 10, bottom: 5),
              decoration: controller.selectedCat == i
                  ? const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(width: 3, color: ColorApp.primaryColor),
                      ),
                    )
                  : null,
              child: Text(
                  "${translateDatabase(categoriesModel.nameAr,categoriesModel.name!)}",
                style: const TextStyle(fontSize: 20, color: ColorApp.textColor),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
