/*import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:news/api/api_manager.dart';
import 'package:news/model/NewsResponse.dart';
import 'package:news/ui/home/category%20details/news/news_item.dart';

import '../../../../model/SourceResponse.dart';
import '../../../../utiles/app_colors.dart';

class NewsWidget extends StatefulWidget {
  Source source;
   NewsWidget({super.key,required this.source});

  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  List<News> newsList = [];
  int page = 1;
  bool isLoading = false;
  bool hasMore = true;
  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;

    return FutureBuilder<NewsResponse?>(future: ApiManager.getNewsBySourceId(widget.source.id??''),
        builder: (context, snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting){
    return Center(child: CircularProgressIndicator(color: AppColors.greyColor,));
    }else if(snapshot.hasError){
    return Center(
    child: Column(children: [
    Text('wrong'.tr(),style: Theme.of(context).textTheme.labelMedium),
    ElevatedButton(onPressed: (){ApiManager.getNewsBySourceId(widget.source.id??'');
    setState(() {

    });}, child: Text('try_again'.tr()))
    ],),
    );
    }
    if (snapshot.data?.status=='error'){
    return Center(
    child: Column(children: [
    Text(snapshot.data!.message!,style: Theme.of(context).textTheme.labelMedium),
    ElevatedButton(onPressed: (){widget.source.id??'';
    setState(() {

    });

    }, child: Text('try_again'.tr()))
    ],),
    );}
    var newsList = snapshot.data?.articles??[];
    return ListView.separated(separatorBuilder: (context, index) {
      return SizedBox(height: height*0.02,);
    },
    itemBuilder:(context, index) {
    return NewsItem(news: newsList[index],);
    } ,
    itemCount: newsList.length,);
    }
    );
  }
}
*/
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:news/api/api_manager.dart';
import 'package:news/model/NewsResponse.dart';
import 'package:news/ui/home/category%20details/news/news_item.dart';

import '../../../../model/SourceResponse.dart';
import '../../../../utiles/app_colors.dart';

class NewsWidget extends StatefulWidget {
  final Source source;

  const NewsWidget({super.key, required this.source});

  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  List<News> newsList = [];
  int page = 1;
  bool isLoading = false;
  bool hasMore = true;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    fetchNews();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent - 200 &&
          !isLoading &&
          hasMore) {
        fetchNews();
      }
    });
  }

  Future<void> fetchNews() async {
    setState(() {
      isLoading = true;
    });
    try {
      var response = await ApiManager.getNewsBySourceId(
        widget.source.id ?? '',
        page: page,
      );
      if (response != null && response.articles != null) {
        setState(() {
          newsList.addAll(response.articles!);
          page++;
          if (response.articles!.isEmpty) {
            hasMore = false;
          }
        });
      } else {
        setState(() {
          hasMore = false;
        });
      }
    } catch (e) {
      debugPrint("Error fetching news: $e");
    }
    setState(() {
      isLoading = false;
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;

    if (newsList.isEmpty && isLoading) {
      return Center(
        child: CircularProgressIndicator(color: AppColors.greyColor),
      );
    }

    if (newsList.isEmpty && !isLoading) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('wrong'.tr(), style: Theme.of(context).textTheme.labelMedium),
            ElevatedButton(
              onPressed: () {
                page = 1;
                newsList.clear();
                hasMore = true;
                fetchNews();
              },
              child: Text('try_again'.tr()),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      controller: _scrollController,
      separatorBuilder: (context, index) {
        return SizedBox(height: height * 0.02);
      },
      itemBuilder: (context, index) {
        if (index < newsList.length) {
          return NewsItem(news: newsList[index]);
        } else {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircularProgressIndicator(color: AppColors.greyColor),
            ),
          );
        }
      },
      itemCount: newsList.length + (hasMore ? 1 : 0),
    );
  }
}
