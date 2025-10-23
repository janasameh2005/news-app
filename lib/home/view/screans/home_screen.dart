import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news/categories/view/widgets/categories_view.dart';
import 'package:news/home/view/widgets/home_drawer.dart';
import 'package:news/categories/data/models/category_model.dart';
import 'package:news/news/view/widgets/news_view.dart';
import '../../../news/view/widgets/search_view.dart'; // 🌟 استيراد شاشة البحث 🌟


class HomeScreen extends StatefulWidget {
  static const String routeName='/home screen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  CategoryModel? selectedCategory;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(selectedCategory==null?'Home':selectedCategory!.name),
        actions: [IconButton(onPressed: (){
          // 🌟 استدعاء شاشة البحث 🌟
          Navigator.of(context).push(MaterialPageRoute(builder: (_) => SearchView()));
        }, icon:Icon(Icons.search))],),
      drawer: HomeDrawer(onGoToHomeClicked: resetSelectedCategory,),
      body: selectedCategory==null?CategoriesView(onCategorySelected: onCategorySelected,):NewsView(categoryId: selectedCategory!.id,),
    );
  }
  void onCategorySelected(CategoryModel category)
  {
    selectedCategory=category;
    setState(() {

    });
  }
  void resetSelectedCategory(){
    if(selectedCategory==null)return;
    selectedCategory=null;
    setState(() {});
  }
}
