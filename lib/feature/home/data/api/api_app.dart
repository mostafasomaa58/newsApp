import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news_app/core/network/utils/network.dart';
import 'package:news_app/feature/home/data/model/artical_model.dart';

class ApiApp {
  static Future<NetworkResult<ArticleModel>> getArticle() async {
    // https:// newsapi.org/v2/everything?q=bitcoin&apiKey=05177a5fe59543b59ee5a1f09e5ea102
    try {
      Uri url = Uri.https("newsapi.org", "/v2/everything", {
        "q": "bitcoin",
        "apiKey": "05177a5fe59543b59ee5a1f09e5ea102",
      });
      var response = await http.get(url);

      String responseBody = response.body;
      Map<String, dynamic> json = jsonDecode(responseBody);
      return NetworkSuccess(ArticleModel.fromJson(json));
    } catch (e) {
      return NetworkError(e.toString());
    }
  }
}
