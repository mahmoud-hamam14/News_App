import 'package:dio/dio.dart';
import 'package:news_app_ui_setup/models/article_model.dart';

class NewsService {
  final Dio dio;
  NewsService(this.dio);

  Future<List<ArticleModel>> getTopHeadlines({required String category}) async {
    // Changed return type to Future<List<ArticleModel>>
    try {
      Response response = await dio.get(
          'https://newsapi.org/v2/everything?apiKey=281757a530d44d23853d997022646aa8&q=$category');

      Map<String, dynamic> jsonData = response.data;

      List<dynamic> articles = jsonData['articles'];

      List<ArticleModel> articleList = [];

      // ignore: unused_local_variable
      for (var article in articles) {
        ArticleModel articleModel = ArticleModel.fromJson(article);
        articleList.add(articleModel);
      }

      return articleList;
    } catch (e) {
      // Handle error appropriately
      return []; // Return an empty list on error
    }
  }
}
