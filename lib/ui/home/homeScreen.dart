import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:news/model/category.dart';
import 'package:news/ui/home/category%20details/category_details.dart';
import 'package:news/ui/home/category%20fragment/category_frag.dart';
import 'package:news/ui/home/drawer/home_drawer.dart';

import '../../model/SourceResponse.dart';
import '../../utiles/app_routes.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Source? selectedSource;
  Category? selectedCategory;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          selectedCategory == null ? 'home'.tr() : selectedCategory!.title,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        actions:
            selectedCategory != null
                ? [
                  IconButton(
                    onPressed: () {
                      if (selectedCategory != null) {
                        Navigator.pushNamed(
                          context,
                          AppRoutes.searchRouteName,
                          arguments: selectedCategory,
                        );
                      }
                    },
                    icon: Icon(
                      Icons.search,
                      color: Theme.of(context).indicatorColor,
                    ),
                  ),
                ]
                : null,
      ),
      body:
          selectedCategory == null
              ? CategoryFragment(onCategoryItemClick: onCategoryItemClick)
              : CategoryDetails(category: selectedCategory!),
      drawer: Drawer(child: HomeDrawer(onDrawerItemClick: onDrawerItemClick)),
    );
  }

  void onCategoryItemClick(Category newCategory) {
    setState(() {
      selectedCategory = newCategory;
    });
  }

  void onDrawerItemClick() {
    setState(() {
      selectedCategory = null;
    });
    Navigator.pop(context);
  }
}
