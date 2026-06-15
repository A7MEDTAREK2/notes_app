import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../utils/colors manegments.dart';
import '../utils/txt_style.dart';

class AppBotton extends StatelessWidget {
  final double? width; // يفضل تخليها final وماتسبهاش طايرة
  final String txt;
  final VoidCallback? onTap;
  final Widget? icon;


  const AppBotton({super.key, required this.width, required this.txt, this.onTap , this.icon});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 48,
        width: width,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colorsmanegments.yellow, // هيفضل أصفر ينور في الوضعين
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(mainAxisAlignment: MainAxisAlignment.center,
          children: [ if (icon != null) ...[
            icon!,
            const SizedBox(width: 8),
          ],
            Text(txt.tr(), style: TxtStyle.size14w800primary),
          ],
        ),
      ),
    );
  }
}