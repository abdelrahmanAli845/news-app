import 'package:flutter/material.dart';
import 'package:news/utiles/app_assets.dart';

class Category {
  String id;
  String title;
  String image;

  Category({required this.id, required this.image, required this.title});

  static List<Category> getCategoriesList(ThemeMode appTheme) {
    return [
      Category(
        id: 'general',
        image:
            appTheme == ThemeMode.light
                ? AppAssets.genralDark
                : AppAssets.genralLight,
        title: 'General',
      ),

      Category(
        id: 'technology',
        image:
            appTheme == ThemeMode.light
                ? AppAssets.technologyLight
                : AppAssets.technologyDark,
        title: 'Technology',
      ),
      Category(
        id: 'sports',
        image:
            appTheme == ThemeMode.light
                ? AppAssets.sportDark
                : AppAssets.sportLight,
        title: 'Sports',
      ),
      Category(
        id: 'health',
        image:
            appTheme == ThemeMode.light
                ? AppAssets.healthDark
                : AppAssets.healthLight,
        title: 'Health',
      ),
      Category(
        id: 'entertainment',
        image:
            appTheme == ThemeMode.light
                ? AppAssets.enterainmentDark
                : AppAssets.enterainmentLight,
        title: 'Entertainment',
      ),
      Category(
        id: 'business',
        image:
            appTheme == ThemeMode.light
                ? AppAssets.businessDark
                : AppAssets.businessLight,
        title: 'Business',
      ),
      Category(
        id: 'science',
        image:
            appTheme == ThemeMode.light
                ? AppAssets.scienceDark
                : AppAssets.scienceLight,
        title: 'Science',
      ),
    ];
  }
}
