import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ErrorIndicator extends StatelessWidget {
  String errorMessage;
  ErrorIndicator([this.errorMessage='Something went wrong']);
  @override
  Widget build(BuildContext context) {
   return Center(child:Text(errorMessage,style:Theme.of(context).textTheme.titleMedium,),);
  }
}
