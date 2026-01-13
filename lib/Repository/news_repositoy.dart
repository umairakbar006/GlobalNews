import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:global_village/Models/newsChannelsHeadlines.dart';
import 'package:global_village/Models/categoriesModel.dart';

class NewsRepository {
  Future<ChannelsHeadlinesModel> fetchNewsApi(String name) async {
    String url =
        'https://newsapi.org/v2/top-headlines?sources=$name&apiKey=e3deaca9b34f433c85bdcd827aa14a7e';
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return ChannelsHeadlinesModel.fromJson(body);
    }
    throw Exception('Error!');
  }

  Future<Categoriesmodel> fetchcategoriesApi(String category) async {
    String url =
        'https://newsapi.org/v2/everything?q=$category&apiKey=e3deaca9b34f433c85bdcd827aa14a7e';
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return Categoriesmodel.fromJson(body);
    }
    throw Exception('Error!');
  }
}
