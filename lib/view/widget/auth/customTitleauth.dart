// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class CoustomTiltelText extends StatelessWidget {
 final String title;
  const CoustomTiltelText({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return             Text(title,style: Theme.of(context).textTheme.titleLarge,textAlign: TextAlign.center,);

  }
}
