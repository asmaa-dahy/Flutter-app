import 'package:acne_detection/core/utils/failure/failure.dart';
import 'package:acne_detection/feature/info/data/models/articles_model.dart';
import 'package:dartz/dartz.dart';


abstract class ArticleRepo {
  Future<Either<Failure,List<Article>>>getAllArticles();
}