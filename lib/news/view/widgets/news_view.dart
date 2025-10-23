import 'package:flutter/material.dart';
import 'package:news/shared/widgets/app_theme.dart';
import 'package:news/news/data/models/news_response.dart';
import 'package:news/sources/data/models/sources_response.dart';
import 'package:news/news/view/widgets/news_item.dart';
import 'package:news/sources/view/widgets/tab_item.dart';
import 'package:news/sources/view_model/sources_view_model.dart';
import 'package:news/shared/widgets/error_indicator.dart';
import 'package:news/shared/widgets/loading_indicator.dart';
import 'package:provider/provider.dart';
import 'package:news/news/data/data_sources/news_data_source.dart';


class NewsView extends StatefulWidget {
  String categoryId;
  NewsView({required this.categoryId});

  @override
  State<NewsView> createState() => _NewsViewState();
}

class _NewsViewState extends State<NewsView> {
  SourcesViewModel sourcesViewModel = SourcesViewModel();

  int currentIndex = 0;

  List<Article> newsList = [];
  final ScrollController scrollController = ScrollController();
  int currentPage = 1;
  bool isLastPage = false;
  bool isLoading = false;
  String? newsErrorMessage;

  @override
  void initState() {
    super.initState();

    scrollController.addListener(() {
      if (scrollController.position.pixels == scrollController.position.maxScrollExtent && !isLastPage && !isLoading) {
        fetchNews(isNewSource: false);
      }
    });
    sourcesViewModel.getSources(widget.categoryId).then((_) {
      if (sourcesViewModel.sources.isNotEmpty) {
        fetchNews();
      }
    });
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }


  void fetchNews({bool isNewSource = true}) async {
    if (isLoading) return;

    if (sourcesViewModel.sources.isEmpty) return;

    setState(() {
      isLoading = true;
      newsErrorMessage = null;
    });

    if (isNewSource) {
      newsList = [];
      currentPage = 1;
      isLastPage = false;
    }

    String sourceId = sourcesViewModel.sources[currentIndex].id ?? '';
    if (sourceId.isEmpty) {
      setState(() {
        isLoading = false;
      });
      return;
    }

    try {

      List<Article> newArticles = await NewsDataSource.getNews(sourceId, page: currentPage);

      if (newArticles.isNotEmpty) {
        newsList.addAll(newArticles);
        currentPage++;
        if (newArticles.length < 10) {
          isLastPage = true;
        }
      } else {
        isLastPage = true;
      }
    } catch (e) {
      newsErrorMessage = 'Failed to load news: $e';
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_)=>sourcesViewModel,
      child: Consumer<SourcesViewModel>(
          builder: (_, viewModel,_) {
            if (viewModel.isLoading) {
              return LoadingIndicator();
            } else if (viewModel.errorMessage!=null) {
              return ErrorIndicator(viewModel.errorMessage!);
            } else {
              List<SourceOne> sources =viewModel.sources;



              return Column(
                children: [
                  DefaultTabController(
                    length: sources.length,
                    child: TabBar(
                      isScrollable: true,
                      dividerColor: Colors.transparent,
                      indicatorColor: AppTheme.white,
                      tabAlignment: TabAlignment.start,
                      labelPadding: EdgeInsetsDirectional.only(start: 16),
                      tabs: sources
                          .map((source) =>
                          TabItem(
                              sourceOne: source,
                              isSelected:
                              currentIndex == sources.indexOf(source)))
                          .toList(),
                      onTap: (index) {
                        setState(() {
                          currentIndex = index;
                        });
                        fetchNews();
                      },
                    ),
                  ),
                  Expanded(

                    child: newsList.isEmpty && !isLoading
                        ? newsErrorMessage != null
                        ? ErrorIndicator(newsErrorMessage!)
                        : Center(child: Text('No News Found',style: Theme.of(context).textTheme.titleMedium,))
                        : ListView.separated(
                      controller: scrollController,
                      padding: EdgeInsets.only(top: 16, left: 16, right: 16),
                      itemCount: newsList.length + (isLoading ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index == newsList.length) {

                          return Center(child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: CircularProgressIndicator(),
                          ));
                        }
                        return NewsItem(newsList[index]);
                      },
                      separatorBuilder: (_, __) => SizedBox(height: 16),
                    ),
                  ),
                ],
              );
            }
          }
      ),
    );
  }
}