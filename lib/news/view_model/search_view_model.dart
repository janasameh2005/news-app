import 'package:flutter/material.dart';
import 'package:news/news/data/data_sources/news_data_source.dart';
import 'package:news/news/data/models/news_response.dart';

class SearchViewModel with ChangeNotifier {
  List<Article> searchResults = [];
  String? errorMessage;
  bool isLoading = false;
  bool isLastPage = false; // ✅ علشان نعرف لو وصلنا لنهاية الأخبار
  String? currentKeyword;

  int currentPage = 1;
  final int pageSize = 20;

  SearchViewModel() {
    loadTopHeadlines();
  }

  /// تحميل الأخبار العامة في البداية (Top Headlines)
  Future<void> loadTopHeadlines() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      currentPage = 1;
      isLastPage = false;
      searchResults = await NewsDataSource.getNews('', page: currentPage);
      if (searchResults.isEmpty) {
        errorMessage = 'No general news found.';
      }
    } catch (e) {
      errorMessage = 'Failed to load news: $e';
    }

    isLoading = false;
    notifyListeners();
  }

  /// البحث بالكلمة المفتاحية + دعم التحميل التدريجي
  Future<void> searchNews(String keyword) async {

    if (isLoading) return;

    if (currentKeyword != keyword) {
      // أول مرة نكتب الكلمة الجديدة
      currentKeyword = keyword;
      currentPage = 1;
      isLastPage = false;
      searchResults = [];
    }

    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      // لو البحث فاضي → نجيب الأخبار العامة
      if (keyword.trim().isEmpty) {
        await loadTopHeadlines();
        return;
      }

      final newArticles = await NewsDataSource.getNews(
        '',
        page: currentPage,
        searchKeyword: keyword.trim(),
        pageSize: pageSize,
      );

      if (newArticles.isEmpty && currentPage == 1) {
        errorMessage = 'No results found for "$keyword"';
      } else {
        searchResults.addAll(newArticles);
        currentPage++;
        if (newArticles.length < pageSize) {
          isLastPage = true; // مفيش صفحات تانية
        }
      }
    } catch (e) {
      errorMessage = 'Search Error: $e';
    }

    isLoading = false;
    notifyListeners();
    print('🟢 searchNews() called with: $keyword');


  }

  /// لما نمسح مربع البحث نرجع للأخبار العامة
  void clearResults() {
    currentKeyword = null;
    currentPage = 1;
    isLastPage = false;
    searchResults = [];
    notifyListeners();
    loadTopHeadlines();
  }
}

