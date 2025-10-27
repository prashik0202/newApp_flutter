import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsapp/core/resources/data_state.dart';
import 'package:newsapp/features/daily_news/domain/usecases/getArticles.dart';
import 'package:newsapp/features/daily_news/presentation/bloc/article/remote/remote_article_event.dart';
import 'package:newsapp/features/daily_news/presentation/bloc/article/remote/remote_article_state.dart';

// The Bloc listens to events and emits states accordingly.
class RemoteArticlesBloc extends Bloc<RemoteArticleEvents, RemoteArticleState> {

  // This is the use case that fetches articles from the Domain layer.
  final GetArticlesUseCase _getArticlesUseCase;

  // Constructor: takes the use case and initializes the BLoC with an initial state.
  // The initial state is "RemoteArticleLoading" because as soon as the BLoC is created,
  // we assume the app is starting to fetch data.
  RemoteArticlesBloc(this._getArticlesUseCase) : super( const RemoteArticleLoading()) {
    on <GetArticles> (onGetArticles);
  }

  // This function is called whenever the GetArticles event is received.
  void onGetArticles(GetArticles event, Emitter<RemoteArticleState> emit) async {

    // UseCase is called here, which internally calls the repository and API to get data.
    // It returns DataState which can be either success or failure.
    final dataState = await _getArticlesUseCase();

    // If API call was successful and returned non-empty data, emit the "Done" state with articles.
    if(dataState is DataSuccess && dataState.data!.isNotEmpty) {
      emit(
        RemoteArticleDone(dataState.data!)
      );
    }

    // If API call failed, emit the "Error" state with error details.
    if(dataState is DataFailed) {
      emit(
        RemoteArticleError(dataState.error!)
      );
    }
  }

}