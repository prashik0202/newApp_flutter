import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Importing the BLoC (Business Logic Component) and its state
// This will allow this UI screen to react to different states like Loading, Error, or Data Loaded.
import 'package:newsapp/features/daily_news/presentation/bloc/article/remote/remote_article_bloc.dart';
import 'package:newsapp/features/daily_news/presentation/bloc/article/remote/remote_article_state.dart';

class DailyNews extends StatelessWidget {
  const DailyNews({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: _buildBody(),
    );
  }

  _buildAppBar() {
    return AppBar(
      title: Text(
        'Daily News'
      ),
    );
  }

  _buildBody() {
    return BlocBuilder<RemoteArticlesBloc, RemoteArticleState>(
      // BlocBuilder listens to the BLoC and rebuilds the UI
      // whenever the state changes.
      builder: (_, state) {
        // 1️⃣ If the state is loading, show a loading spinner
        if(state is RemoteArticleLoading) {
          return const Center(
            child: CupertinoActivityIndicator(),
          );
        }

        // 2️⃣ If there's an error, display an error icon
        if(state is RemoteArticleError) {
          return const Center(child: Icon(Icons.refresh));
        }

        // 3️⃣ If the articles are successfully loaded, display them in a ListView
        if(state is RemoteArticleDone) {
          return ListView.builder(itemBuilder: (context, index) {
            return ListTile(
              title: Text(state.articles![index].title ?? "News Title"),
            );
          }, itemCount: state.articles!.length);
        }

        // 4️⃣ Default empty UI when no state matches
        return const SizedBox();
      },
    );
  }
}
