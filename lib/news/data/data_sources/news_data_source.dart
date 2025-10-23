import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news/shared/api_constants.dart';
import 'package:news/news/data/models/news_response.dart';

class NewsDataSource {
  static Future<List<Article>> getNews(
      String sourceId, {
        int page = 1,
        String? searchKeyword,
        int pageSize = 20,
      }) async {
    Map<String, String> queryParameters = {
      'apiKey': APIConstants.apiKey,
      'page': page.toString(),
      'pageSize': pageSize.toString(),
    };

    String endPoint;

    // 🌍 تحديد اللغة بناءً على الكلمة المكتوبة
    String language = _detectLanguage(searchKeyword ?? '');

    if (searchKeyword != null && searchKeyword.isNotEmpty) {
      // ✅ البحث بالكلمة المفتاحية
      queryParameters['q'] = searchKeyword;
      queryParameters['language'] = language;
      queryParameters['sortBy'] = 'publishedAt';
      endPoint = APIConstants.everythingEndPoint;
    } else if (sourceId.isNotEmpty) {
      // الأخبار حسب المصدر
      queryParameters['sources'] = sourceId;
      endPoint = APIConstants.newsEndPoint;
    } else {
      // الأخبار العامة (Top Headlines)
      queryParameters['country'] =
      language == 'ar' ? 'eg' : 'us'; // 🇪🇬 لو عربي، 🇺🇸 لو إنجليزي
      endPoint = APIConstants.newsEndPoint;
    }

    Uri uri = Uri.https(APIConstants.baseURL, endPoint, queryParameters);

    print('📡 Fetching: $uri'); // Debug فقط

    http.Response response = await http.get(uri);
    Map<String, dynamic> json = jsonDecode(response.body);

    if (json['status'] != 'ok') {
      String apiError = json['message'] ?? 'Failed to get news';
      throw Exception(apiError);
    }

    NewsResponse newsResponse = NewsResponse.fromJson(json);
    return newsResponse.articles ?? [];
  }

  // 🧠 دالة ذكية لتحديد اللغة (عربي أو إنجليزي)
  static String _detectLanguage(String text) {
    if (text.trim().isEmpty) return 'en';
    final arabicRegex = RegExp(r'[\u0600-\u06FF]');
    return arabicRegex.hasMatch(text) ? 'ar' : 'en';
  }
}


