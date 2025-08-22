import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:news/model/category.dart';
import 'package:news/ui/home/category%20fragment/widget/category_item.dart';
import 'package:provider/provider.dart';

import '../../../providers/app_theme_provider.dart';

typedef OnCategoryItemClick = void Function(Category);

class CategoryFragment extends StatelessWidget {
  OnCategoryItemClick onCategoryItemClick;

  CategoryFragment({super.key, required this.onCategoryItemClick});

  List<Category> categoriesList = [];
  late AppThemeProvider appThemeProvider;

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    appThemeProvider = Provider.of<AppThemeProvider>(context);

    categoriesList = Category.getCategoriesList(appThemeProvider.appTheme);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.04),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'good_morning'.tr(),
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          SizedBox(height: height * 0.02),
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    onCategoryItemClick(categoriesList[index]);
                  },
                  child: CategoryItem(
                    category: categoriesList[index],
                    index: index,
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return SizedBox(height: height * 0.02);
              },
              itemCount: 7,
            ),
          ),
        ],
      ),
    );
  }
}
