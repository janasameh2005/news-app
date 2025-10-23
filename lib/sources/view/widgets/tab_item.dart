import 'package:flutter/material.dart';
import 'package:news/sources/data/models/sources_response.dart';

class TabItem extends StatelessWidget {
  TabItem({required this.sourceOne, required this.isSelected});

  SourceOne sourceOne;
  bool isSelected;

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Text(
      sourceOne.name ?? 'Unknown',
      style: isSelected ? textTheme.titleMedium : textTheme.titleSmall,
    );
  }
}

