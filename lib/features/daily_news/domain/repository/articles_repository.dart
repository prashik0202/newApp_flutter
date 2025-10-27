import 'package:newsapp/core/resources/data_state.dart';
import 'package:newsapp/features/daily_news/domain/entities/articles.dart';

abstract class ArticlesRepository {
  Future<DataState<List<ArticlesEntity>>> getNewsArticles();
}