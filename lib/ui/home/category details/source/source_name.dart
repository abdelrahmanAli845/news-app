import 'package:flutter/material.dart';
import 'package:news/model/SourceResponse.dart';

class SourceName extends StatelessWidget {
  Source source;
  bool isSelected;

  SourceName({super.key, required this.source, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    return Text(
      source.name ?? '',
      style:
          isSelected
              ? Theme.of(context).textTheme.labelLarge
              : Theme.of(context).textTheme.labelMedium,
    );
  }
}
