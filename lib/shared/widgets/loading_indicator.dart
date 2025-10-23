import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news/shared/widgets/app_theme.dart';

class LoadingIndicator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
 return Center(child:CircularProgressIndicator(color: AppTheme.white,),);
  }
}
