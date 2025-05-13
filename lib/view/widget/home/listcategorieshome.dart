import 'package:ecomars/controller/home/homecontroller.dart';
import 'package:ecomars/core/constant/color.dart';
import 'package:ecomars/core/functions/translateData.dart';
import 'package:ecomars/data/model/categories.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ListCategoriesHome extends GetView<HomeControllerImp> {
  const ListCategoriesHome({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.separated(
        separatorBuilder: (context, index) => const SizedBox(width: 10),
        itemCount: controller.categories.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
           return CategoryItem(
            index: index,
            categoriesModel:
                Categories.fromJson(controller.categories[index]),
          );
        }
      ),
    );
  }
}

// CategoryItem should be a widget that displays the category UI
class CategoryItem extends GetView<HomeControllerImp> {
  final Categories categoriesModel;
  final int? index;
  const CategoryItem({super.key, required this.categoriesModel,required this.index});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        controller.goToItems(controller.categories, index!, categoriesModel.id!);
      },
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: ColorApp.secondColor,
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 10),
            height: 69,
            width: 70,
            child: Image.asset("lib/assets/images/logo.jpg"),
          ),
          Text(
             "${translateDatabase(categoriesModel.nameAr,categoriesModel.name!)}", // Directly access name
            style: const TextStyle(fontSize: 13, color: ColorApp.blackColor),
          ),
        ],
      ),
    );
  }
}
