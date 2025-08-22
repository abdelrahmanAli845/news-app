import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../utiles/app_assets.dart';
import '../../../../utiles/app_colors.dart';
import '../../../../utiles/app_styles.dart';

class DrawerItem extends StatelessWidget {
  String icon;
  String title;

  DrawerItem({super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.04,
        vertical: height * 0.02,
      ),
      child: Row(
        children: [
          Image.asset(icon, color: AppColors.whiteColor),
          SizedBox(width: width * 0.04),
          Text(title.tr(), style: AppStyles.bold20White),
        ],
      ),
    );
  }
}
