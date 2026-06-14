
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../utils/colors manegments.dart';
import '../utils/txt_style.dart';

class AppBotton extends StatelessWidget {
  double? width;
  String txt;
  final VoidCallback? onTap;

  AppBotton({super.key, required this.width, required this.txt,this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(onTap: onTap,
      child: Container(
        height: 48,
        width: width,
        alignment: .center,
        decoration: BoxDecoration(
          color: Colorsmanegments.yellow,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(txt.tr(), style: TxtStyle.size14w800primary),
      ),
    );
  }
}
