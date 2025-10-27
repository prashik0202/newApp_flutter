import 'package:newsapp/core/resources/data_state.dart';
import 'package:newsapp/core/usecases/usecase.dart';
import 'package:newsapp/features/daily_news/domain/entities/articles.dart';
import 'package:newsapp/features/daily_news/domain/repository/articles_repository.dart';

class GetArticlesUseCase implements UseCase<DataState<List<ArticlesEntity>>, void> {

  final ArticlesRepository _articlesRepository;

  GetArticlesUseCase(this._articlesRepository);

  @override
  Future<DataState<List<ArticlesEntity>>> call({void params}) {
    // TODO: implement call
    return _articlesRepository.getNewsArticles();
  }
  
}