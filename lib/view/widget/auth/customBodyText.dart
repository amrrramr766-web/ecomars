// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Custombodytext extends StatelessWidget {
 final String bodyText;
  const Custombodytext({
    super.key,
    required this.bodyText,
  });

  @override
  Widget build(BuildContext context) {
    return  Container(
              padding: const EdgeInsets.symmetric(horizontal: 10).w,
              child:  Text(bodyText,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
              ),
            );
  }
}
