import 'package:flutter/material.dart';
import 'package:news/sources/data/data_source/sources_data_source.dart';
import 'package:news/sources/data/models/sources_response.dart';

class SourcesViewModel with ChangeNotifier
{
SourcesAPIDataSource dataSource=SourcesAPIDataSource();
 List<SourceOne>sources=[];
 String?  errorMessage;
 bool isLoading=false;
 Future<void>getSources(String categoryId) async{
   isLoading=true;
  try {
    sources = await dataSource.getSources(categoryId);
  }
 catch(error){
errorMessage=error.toString();
 }
 isLoading=false;
  notifyListeners();
 }
}