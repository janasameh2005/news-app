import 'dart:convert';

SourcesResponse sourcesResponseFromJson(String str) => SourcesResponse.fromJson(json.decode(str));


class SourcesResponse {
    String? status;
    List<SourceOne>? sources;

    SourcesResponse({this.status, this.sources});

    SourcesResponse.fromJson(Map<String, dynamic> json) {
        status = json['status'];
        if (json['sources'] != null) {
            sources = <SourceOne>[];
            json['sources'].forEach((v) {
                sources!.add(new SourceOne.fromJson(v));
            });
        }
    }
}

class SourceOne {
    String? id;
    String? name;
    String? description;
    String? url;
    String? category;
    String? language;
    String? country;

    SourceOne(
        {this.id,
            this.name,
            this.description,
            this.url,
            this.category,
            this.language,
            this.country});

    SourceOne.fromJson(Map<String, dynamic> json) {
        id = json['id'];
        name = json['name'];
        description = json['description'];
        url = json['url'];
        category = json['category'];
        language = json['language'];
        country = json['country'];
    }
}
