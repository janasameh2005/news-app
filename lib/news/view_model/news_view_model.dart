import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news/shared/api_constants.dart';
import 'package:news/news/data/models/news_response.dart';

class NewsDataSource{
  static Future<List<Article>> getNews(String sourceId, {int page = 1, String? searchKeyword}) async {

    Map<String, String> queryParameters = {
      'apiKey': APIConstants.apiKey,
      'page': page.toString(),
    };

    String endPoint;

    // 🌟 قائمة اللغات المدعومة: عربي وإنجليزي 🌟
    queryParameters['language'] = 'en,ar'; // جلب الأخبار باللغة الإنجليزية والعربية

    // 🌟 منطق التصفية والتحميل الأولي 🌟
    if (searchKeyword != null && searchKeyword.isNotEmpty) {
      // حالة البحث: نستخدم everything ونضيف الكلمة المفتاحية
      queryParameters['q'] = searchKeyword;
      endPoint = APIConstants.everythingEndPoint;

    }
    // منطق جلب الأخبار حسب المصدر (نستخدم Top Headlines)
    else if (sourceId.isNotEmpty) {
      // Top-headlines لا يدعم language:en,ar معاً، لكنه يعمل بشكل جيد مع sources
      queryParameters.remove('language'); // إزالة اللغة عند وجود مصدر محدد
      queryParameters['sources'] = sourceId;
      endPoint = APIConstants.newsEndPoint; // /v2/top-headlines
    }
    // حالة التحميل الأولي (عندما يكون الحقل فارغاً): نستخدم everything مع لغات عالمية
    else {
      // يمكن أن نضيف sortBy: 'publishedAt' لضمان أن تكون الأخبار حديثة
      queryParameters['sortBy'] = 'publishedAt';
      endPoint = APIConstants.everythingEndPoint;
    }

    Uri uri = Uri.https(APIConstants.baseURL, endPoint, queryParameters);

    http.Response response = await http.get(uri);
    Map<String, dynamic> json = jsonDecode(response.body);
    NewsResponse newsResponse= NewsResponse.fromJson(json);

    if(newsResponse.status=='ok'&&newsResponse.articles!=null)
    {
      return newsResponse.articles!;
    }
    else
    {
      String apiError = json['message'] ?? 'Failed to get news';
      throw Exception('API Error: $apiError');
    }
  }
}