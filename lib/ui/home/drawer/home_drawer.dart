import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:news/providers/app_theme_provider.dart';
import 'package:news/ui/home/drawer/widget/app_config.dart';
import 'package:news/ui/home/drawer/widget/drawer_item.dart';
import 'package:news/utiles/app_assets.dart';
import 'package:news/utiles/app_colors.dart';
import 'package:news/utiles/app_styles.dart';
import 'package:provider/provider.dart';

typedef OnDrawerItemClick = void Function();

class HomeDrawer extends StatelessWidget {
  OnDrawerItemClick onDrawerItemClick;

  HomeDrawer({super.key, required this.onDrawerItemClick});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    bool isEnglish = context.locale.languageCode == 'en';
    var themeProvider = Provider.of<AppThemeProvider>(context);
    bool isDark = themeProvider.appTheme == ThemeMode.dark;

    return Container(
      color: AppColors.blackColor,
      child: Column(
        children: [
          Container(
            alignment: Alignment.center,
            width: double.infinity,
            height: height * 0.25,
            color: AppColors.whiteColor,
            child: Text('news_app'.tr(), style: AppStyles.bold24Black),
          ),
          InkWell(
            onTap: () {
              onDrawerItemClick();
            },
            child: DrawerItem(title: 'go_home', icon: AppAssets.homeIcon),
          ),
          Divider(
            color: AppColors.whiteColor,
            thickness: 2,
            indent: width * 0.04,
            endIndent: width * 0.04,
          ),
          DrawerItem(title: 'theme', icon: AppAssets.themeIcon),
          GestureDetector(
            onTap: () {
              themeProvider.changeTheme(
                isDark ? ThemeMode.light : ThemeMode.dark,
              );
            },
            child: AppConfig(text: isDark ? 'dark'.tr() : 'light'.tr()),
          ),
          Divider(
            color: AppColors.whiteColor,
            thickness: 2,
            indent: width * 0.04,
            endIndent: width * 0.04,
          ),
          DrawerItem(title: 'language', icon: AppAssets.langIcon),
          GestureDetector(
            onTap: () {
              context.setLocale(isEnglish ? Locale('ar') : Locale('en'));
            },
            child: AppConfig(text: isEnglish ? 'english'.tr() : 'arabic'.tr()),
          ),
        ],
      ),
    );
  }
}
