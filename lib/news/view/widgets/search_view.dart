import 'dart:async';
import 'package:flutter/material.dart';
import 'package:news/news/view/widgets/news_item.dart';
import 'package:news/shared/widgets/error_indicator.dart';
import 'package:news/shared/widgets/loading_indicator.dart';
import 'package:provider/provider.dart';
import '../../view_model/search_view_model.dart';

class SearchView extends StatefulWidget {
  static const String routeName = '/search-view';

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  final TextEditingController searchController = TextEditingController();
  final ScrollController scrollController = ScrollController();
  Timer? _debounce;
  String _currentQuery = '';

  @override
  void initState() {
    super.initState();
    scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    searchController.dispose();
    scrollController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onScroll() {
    final viewModel = Provider.of<SearchViewModel>(context, listen: false);
    if (scrollController.position.pixels ==
        scrollController.position.maxScrollExtent &&
        !viewModel.isLoading &&
        !viewModel.isLastPage) {
      viewModel.searchNews(_currentQuery.isNotEmpty ? _currentQuery : 'news');
    }
  }

  void _startSearch(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      _performSearch(query);
    });
  }

  void _performSearch(String query) {
    String trimmedQuery = query.trim();
    final viewModel = Provider.of<SearchViewModel>(context, listen: false);

    if (trimmedQuery.isEmpty) {
      _currentQuery = '';
      viewModel.clearResults();
      return;
    }

    setState(() => _currentQuery = trimmedQuery);
    viewModel.searchNews(trimmedQuery);
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SearchViewModel(),
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 70,
          automaticallyImplyLeading: false,
          title: Consumer<SearchViewModel>(
            builder: (context, viewModel, child) {
              return Container(
                padding: EdgeInsets.symmetric(horizontal: 4.0),
                decoration: BoxDecoration(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  borderRadius: BorderRadius.circular(20.0),
                  border: Border.all(
                    color: Colors.white,
                    width: 1.5,
                  ),
                ),
                child: TextField(
                  controller: searchController,
                  onChanged: _startSearch,
                  onSubmitted: _performSearch,
                  autofocus: true,
                  style: Theme.of(context).textTheme.titleSmall,
                  decoration: InputDecoration(
                    hintText: "Search news...",
                    hintStyle: Theme.of(context)
                        .textTheme
                        .titleSmall!
                        .copyWith(color: Colors.grey),
                    border: InputBorder.none,
                    prefixIcon:
                    Icon(Icons.search, color: Colors.white,),
                    suffixIcon: IconButton(
                      icon: Icon(Icons.close,
                          color:Colors.white),
                      onPressed: () {
                        if (searchController.text.isEmpty) {
                          Navigator.of(context).pop();
                        } else {
                          searchController.clear();
                          setState(() => _currentQuery = '');
                          viewModel.clearResults();
                        }
                      },
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        body: Consumer<SearchViewModel>(
          builder: (context, viewModel, child) {
            if (viewModel.isLoading && viewModel.searchResults.isEmpty) {
              return LoadingIndicator();
            } else if (viewModel.errorMessage != null) {
              return ErrorIndicator(viewModel.errorMessage!);
            } else if (viewModel.searchResults.isEmpty) {
              return Center(
                child: Text('No news found.',
                    style: Theme.of(context).textTheme.titleMedium),
              );
            } else {
              return ListView.separated(
                controller: scrollController,
                padding: EdgeInsets.all(16),
                itemCount:
                viewModel.searchResults.length + (viewModel.isLoading ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == viewModel.searchResults.length) {
                    return Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16.0),
                          child: CircularProgressIndicator(),
                        ));
                  }
                  return NewsItem(viewModel.searchResults[index]);
                },
                separatorBuilder: (_, __) => SizedBox(height: 16),
              );
            }
          },
        ),
      ),
    );
  }
}
