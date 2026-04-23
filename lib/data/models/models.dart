
import 'dart:core';
import 'dart:developer';

class ArticlesList{
  String ? status;
  int ?totalResult;
  //List<Map<String,dynamic>>?articles;
  List<Article>?articles;
  ArticlesList(this.status,this.totalResult,this.articles);
  ArticlesList.fromJason(Map<String,dynamic>json){
    status=json["status"];
    totalResult=json["totalResult"];
    if (json["articles"] != null) {
      articles = <Article>[];
      json["articles"].forEach((val) {
        articles!.add(Article.fromjason(val));
      });
    }



  }


}

class Article{
  String ?author;
  String ?title;
  String ?description;
  String ?urlToImage;
  String ?publishedAt;
  String ?content;
  Article(this.author,this.title,this.description,this.urlToImage,this.publishedAt,this.content);

  Article.fromjason(Map<String,dynamic> json){
    author=json["author"];
    title=json["title"];
    description=json["description"];
    urlToImage=json["urlToImage"];
    publishedAt=json["publishedAt"];
    content=json["content"];



  }

}