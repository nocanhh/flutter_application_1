import 'package:dio/dio.dart';
import 'model/article.dart';

class NewsApiService {
  Future<List<Article>> getAllNews() async {
    var url =
        "https://newsapi.org/v2/top-headlines?country=us&apiKey=9d2b85c76e714722a1eb2900d7c6dbc6";
    var dio = Dio();
    var response = await dio.request(url);
    List<Article> ls = [];
    if (response.statusCode == 200) {
      Map<String, dynamic> data = response.data;
      List articles = data['articles'];
      ls = articles.map((json) => Article.fromJson(json)).toList();
    } else {
      print("Lỗi kết nối API");
    }
    return ls;
  }
}

var newsAPI = NewsApiService();
