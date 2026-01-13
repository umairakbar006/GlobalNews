import 'package:global_village/Repository/news_repositoy.dart';
import 'package:global_village/Models/newsChannelsHeadlines.dart';
import 'package:global_village/Models/categoriesModel.dart';

class NewsViewModel {
  final _rep = NewsRepository();
  Future<ChannelsHeadlinesModel> fetchNewsApi(String name) async {
    final response = await _rep.fetchNewsApi(name);
    return response;
  }

  Future<Categoriesmodel> fetchcategoriesApi(String category) async {
    final response = await _rep.fetchcategoriesApi(category);
    return response;
  }
}
