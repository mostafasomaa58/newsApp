import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:news_app/core/network/utils/network.dart';
import 'package:news_app/feature/home/data/api/api_app.dart';
import 'package:news_app/feature/home/data/model/artical_model.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());
  //data
  List<Articles> articles = [];
  //logic
  Future<void> getArticles() async {
    emit(GetArticalesLoading());
    final result = await ApiApp.getArticle();
    switch (result) {
      case NetworkSuccess<ArticleModel>():
        articles = result.data.articles ?? [];
        emit(GetArticalesSuccess());
      case NetworkError<ArticleModel>():
        emit(GetArticalesError());
    }
  }
}
