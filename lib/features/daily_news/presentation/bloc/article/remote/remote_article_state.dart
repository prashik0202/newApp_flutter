import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:newsapp/features/daily_news/domain/entities/articles.dart';

abstract class RemoteArticleState extends Equatable {
  final List<ArticlesEntity> ? articles;
  final DioException ? error;

  const RemoteArticleState({this.articles, this.error});

  @override
  List<Object> get props => [articles!, error!];
}

class RemoteArticleLoading extends RemoteArticleState {
  const RemoteArticleLoading();
}

class RemoteArticleDone extends RemoteArticleState {
  const RemoteArticleDone(List<ArticlesEntity> article) : super(articles: article);
}

class RemoteArticleError extends RemoteArticleState {
  const RemoteArticleError(DioException error) : super(error: error);
}