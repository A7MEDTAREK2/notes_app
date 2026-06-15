import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../utils/colors manegments.dart';
import '../utils/txt_style.dart';

class Txtfield extends StatefulWidget {
  final String hintText;
  final Widget? prefixIcon;
  final TextEditingController controller;
  final bool isPassword;
  final int maxLines;
  final int minLines;

  const Txtfield({
    super.key,
    required this.hintText,
    this.prefixIcon,
    required this.controller,
    this.isPassword = false,
    this.maxLines = 1,
    this.minLines = 1,
  });

  @override
  State<Txtfield> createState() => _TxtfieldState();
}

class _TxtfieldState extends State<Txtfield> {
  bool obscureText = true;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final iconColor = isDark ? Colors.white60 : Colors.grey;

    return TextFormField(
      maxLines: widget.isPassword ? 1 : widget.maxLines,
      minLines: widget.minLines,
      controller: widget.controller,
      obscureText: widget.isPassword ? obscureText : false,
      style: TextStyle(color: isDark ? Colors.white : Colors.black), // ✅ نص الكتابة
      decoration: InputDecoration(
        hintText: widget.hintText.tr(),
        hintStyle: TextStyle(
          fontSize: 12,
          color: isDark ? Colors.white38 : Colors.black54,
        ),
        filled: true,
        fillColor: isDark ? Colorsmanegments.fieldDark : Colorsmanegments.field, // ✅
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        prefixIcon: widget.prefixIcon != null
            ? IconTheme(
          data: IconThemeData(color: iconColor), // ✅ يلون أي أيقونة جواه
          child: widget.prefixIcon!,
        )
            : null,
        suffixIcon: widget.isPassword
            ? IconButton(
          icon: Icon(
            obscureText
                ? Icons.visibility_off_outlined
                : Icons.visibility,
            color: iconColor, // ✅
          ),
          onPressed: () {
            setState(() {
              obscureText = !obscureText;
            });
          },
        )
            : null,
      ),
    );
  }
}