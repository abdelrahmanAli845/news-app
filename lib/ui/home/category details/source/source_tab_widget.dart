import 'package:flutter/material.dart';
import 'package:news/ui/home/category%20details/news/news_widget.dart';
import 'package:news/ui/home/category%20details/source/source_name.dart';
import 'package:news/utiles/app_colors.dart';

import '../../../../model/SourceResponse.dart';

class SourceTabWidget extends StatefulWidget {
  List<Source> sourceList;

  SourceTabWidget({required this.sourceList});

  @override
  State<SourceTabWidget> createState() => _SourceTabWidgetState();
}

class _SourceTabWidgetState extends State<SourceTabWidget> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;

    return DefaultTabController(
      length: widget.sourceList.length,
      child: Column(
        children: [
          TabBar(
            isScrollable: true,
            onTap: (value) {
              selectedIndex = value;
              setState(() {});
            },
            dividerColor: AppColors.transparentColor,
            tabAlignment: TabAlignment.start,
            indicatorColor: Theme.of(context).indicatorColor,
            tabs:
                widget.sourceList.map((sources) {
                  return SourceName(
                    source: sources,
                    isSelected:
                        selectedIndex == widget.sourceList.indexOf(sources),
                  );
                }).toList(),
          ),
          SizedBox(height: height * 0.02),
          Expanded(child: NewsWidget(source: widget.sourceList[selectedIndex])),
        ],
      ),
    );
  }
}
