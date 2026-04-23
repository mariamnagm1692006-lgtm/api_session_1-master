import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:untitled1/data/models/models.dart';

class ApiHelper {
  Future<ArticlesList> getArticles() async{
    ///?q=tesla&from=2026-03-23&sortBy=publishedAt&apiKey=2cf83d5c7a6a48b897fdb0b8110a171c
    Uri url = Uri.https(
      "newsapi.org", //authority
      "/v2/everything",
      {
        "q": "tesla",
        "from": "2026-03-23",
        "sortBy": "publishedAt",
        "apiKey": "2cf83d5c7a6a48b897fdb0b8110a171c",
      },
    );
     var response= await http.get(url);
    String responseBody=response.body;
    var json=jsonDecode(responseBody);
    return ArticlesList.fromJason(json);
   log(responseBody);
  }
}
