import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../api/api_manager.dart';
import '../model/NewsResponse.dart';
import '../model/category.dart';
import '../ui/home/category details/news/news_item.dart';
import '../utiles/app_colors.dart';

class SearchScreen extends StatefulWidget {
  final Category category;

  SearchScreen({super.key, required this.category});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(vertical: height * 0.02),
                child: TextField(
                  cursorColor: Theme.of(context).indicatorColor,
                  style: TextStyle(color: Theme.of(context).indicatorColor),
                  onChanged: (value) {
                    setState(() {
                      searchQuery = value;
                    });
                  },
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Theme.of(context).primaryColor,

                    prefixIcon: Icon(
                      Icons.search,
                      color: Theme.of(context).indicatorColor,
                    ),
                    hintText: "Search",
                    hintStyle: TextStyle(
                      color: Theme.of(context).indicatorColor,
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        Icons.close,
                        color: Theme.of(context).indicatorColor,
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),

                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Theme.of(context).indicatorColor,
                        width: 1,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Theme.of(context).indicatorColor,
                        width: 2,
                      ),
                    ),
                  ),
                ),
              ),

              Expanded(
                child: FutureBuilder<NewsResponse?>(
                  future: ApiManager.getNewsBySourceId(
                    widget.category?.id ?? '',
                    query: searchQuery,
                  ),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(
                        child: CircularProgressIndicator(
                          color: AppColors.greyColor,
                        ),
                      );
                    } else if (snapshot.hasError) {
                      return Center(
                        child: Column(
                          children: [
                            Text(
                              'wrong'.tr(),
                              style: Theme.of(context).textTheme.labelMedium,
                            ),
                            ElevatedButton(
                              onPressed: () {
                                setState(() {});
                              },
                              child: Text('try_again'.tr()),
                            ),
                          ],
                        ),
                      );
                    }

                    if (snapshot.data?.status == 'error') {
                      return Center(
                        child: Column(
                          children: [
                            Text(
                              snapshot.data!.message!,
                              style: Theme.of(context).textTheme.labelMedium,
                            ),
                            ElevatedButton(
                              onPressed: () {
                                setState(() {});
                              },
                              child: Text('try_again'.tr()),
                            ),
                          ],
                        ),
                      );
                    }

                    var newsList = snapshot.data?.articles ?? [];
                    return ListView.separated(
                      separatorBuilder: (context, index) {
                        return SizedBox(height: height * 0.02);
                      },
                      itemBuilder: (context, index) {
                        return NewsItem(news: newsList[index]);
                      },
                      itemCount: newsList.length,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
