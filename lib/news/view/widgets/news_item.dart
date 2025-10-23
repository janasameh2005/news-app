import 'package:flutter/material.dart';
import 'package:news/shared/widgets/app_theme.dart';
import 'package:news/news/data/models/news_response.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:url_launcher/url_launcher.dart';

class NewsItem extends StatelessWidget {
  Article article;
  NewsItem(this.article);

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: (){
showModalBottomSheet(backgroundColor: Colors.transparent,
    context: context,isScrollControlled:true,builder:(context){
  return Padding(
    padding:  EdgeInsets.only(bottom:8,left:8,right:8),
    child: SingleChildScrollView(child:
      Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal:8,vertical: 8),
          child: Column(children: [
            ClipRRect(borderRadius: BorderRadius.circular(16),
              child: Image.network(article.urlToImage??
                  'https://upload.wikimedia.org/wikipedia/commons/1/14/No_Image_Available.jpg',
                height: MediaQuery.sizeOf(context).height * 0.30,
                width: double.infinity,
                fit: BoxFit.fill,),
            ),
            SizedBox(height: 8,),
            Text(article.title??'There is no title to view'),
            SizedBox(height: 8,),
            Text(article.description??''),
            SizedBox(height: 8,),
            SizedBox(width:double.infinity,
              child: ElevatedButton( onPressed: () async {
                final url = Uri.parse(article.url!);
                if (await canLaunchUrl(url)) {
                  await launchUrl(url);
                } else {
                  throw 'Could not launch $url';
                }
              },
                child:Text('View Full Article',style: Theme.of(context).textTheme.titleMedium,),style:
                ElevatedButton.styleFrom(foregroundColor:AppTheme.white,backgroundColor:AppTheme.black,shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(16),
                )),),
            )
          ],),
        ),
      ),),
  );}
);
 },
      child: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.white),
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                article.urlToImage ?? 'https://upload.wikimedia.org/wikipedia/commons/1/14/No_Image_Available.jpg',
                height: MediaQuery.sizeOf(context).height * 0.25,
                width: double.infinity,
                fit: BoxFit.fill,
              ),
            ),
            SizedBox(height: 10,),
            Text(
              article.title ?? 'No Title Available',
              style: textTheme.titleMedium,
            ),
            SizedBox(height: 10,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'By : ${article.source?.name ?? 'Unknown Source'}',
                  style: textTheme.labelSmall,
                ),
                Text(
                  timeago.format(article.publishedAt ?? DateTime.now()),
                  style: textTheme.labelSmall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}