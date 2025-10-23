import 'package:news/sources/data/models/sources_response.dart';

class NewsResponse {
    String? status;
    int? totalResults;
    List<Article>? articles;

    NewsResponse({this.status, this.totalResults, this.articles});

    NewsResponse.fromJson(Map<String, dynamic> json) {
        status = json['status'];
        totalResults = json['totalResults'];
        if (json['articles'] != null) {
            articles = <Article>[];
            json['articles'].forEach((v) {
                articles!.add(new Article.fromJson(v));
            });
        }
    }
}

class Article {
    SourceOne? source;
    String? author;
    String? title;
    String? description;
    String? url;
    String? urlToImage;
    DateTime? publishedAt;
    String? content;

    Article(
        {this.source,
            this.author,
            this.title,
            this.description,
            this.url,
            this.urlToImage,
            this.publishedAt,
            this.content});

    Article.fromJson(Map<String, dynamic> json) {
        source =
        json['source'] != null ? new SourceOne.fromJson(json['source']) : null;
        author = json['author'];
        title = json['title'];
        description = json['description'];
        url = json['url'];
        urlToImage = json['urlToImage'];
        publishedAt = json['publishedAt'] != null ? DateTime.parse(json['publishedAt']) : null;
        content = json['content'];
    }
}

