import 'package:flutter/material.dart';
import 'package:slot_box/core/theme/app_colors.dart';

Widget containerWidget(Widget w) {
  return Container(
    padding: EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border.all(color: AppColors.outlineVarient, width: 1.5),
      borderRadius: BorderRadius.circular(12),
    ),
    child: w,
  );
}
