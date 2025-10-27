import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:newsapp/features/daily_news/data/data_source/remote/news_api_service.dart';
import 'package:newsapp/features/daily_news/domain/repository/articles_repository.dart';
import 'package:newsapp/features/daily_news/data/repository/article_repository_impl.dart';
import 'package:newsapp/features/daily_news/domain/usecases/getArticles.dart';
import 'package:newsapp/features/daily_news/presentation/bloc/article/remote/remote_article_bloc.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  // Dio
  sl.registerSingleton<Dio>(Dio());

  // Dependencies
  sl.registerSingleton<NewsApiService>(NewsApiService(sl()));

  sl.registerSingleton<ArticlesRepository>(ArticleRepositoryImpl(sl()));

  // UseCases
  sl.registerSingleton<GetArticlesUseCase>(GetArticlesUseCase(sl()));

  // Blocs
  sl.registerFactory<RemoteArticlesBloc>(() => RemoteArticlesBloc(sl()));
}
