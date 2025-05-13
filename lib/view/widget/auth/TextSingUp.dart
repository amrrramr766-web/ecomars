// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';


import 'package:ecomars/core/constant/color.dart';

class TextSingUP extends StatelessWidget {
  final String textone;
  final String textwo;
  final void Function() onTap;


  const TextSingUP({
    super.key,
    required this.textone,
    required this.textwo,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return  Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

             Text(textone,textAlign: TextAlign.end,),
            InkWell(
              onTap: onTap,
              child: Text(textwo,textAlign: TextAlign.end,style: const TextStyle(color: ColorApp.primaryColor),)),
              ],
            );
  }
}
