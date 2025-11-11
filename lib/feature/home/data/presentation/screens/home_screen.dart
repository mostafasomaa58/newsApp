import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/feature/home/data/api/api_app.dart';
import 'package:news_app/feature/home/data/presentation/controller/cubit/home_cubit.dart';
import 'package:news_app/feature/home/data/presentation/screens/widget/image_item_widget.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  static const routeName = 'HomeScreen';
  final HomeCubit homeCubit = HomeCubit();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff202020),
      appBar: AppBar(
        backgroundColor: Color(0xff1877F2),
        title: Text(
          'News App',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        bloc: homeCubit..getArticles(),
        builder: (context, state) {
          if (state is GetArticalesLoading) {
            return Skeletonizer(
              enabled: true,
              child: ListView.builder(
                itemBuilder: (context, index) {
                  return ImageItemWidget(
                    image: dummyImage,
                    title: "Dumy dumydumyyyyyyyyyyyyyy",
                  );
                },
              
                itemCount:10,
              ),
            );
          }
          if (state is GetArticalesError) {
            return Center(child: Text("Error"));
          }
          return ListView.builder(
            itemBuilder: (context, index) {
              return ImageItemWidget(
                image: homeCubit.articles[index].urlToImage ?? dummyImage,
                title: homeCubit.articles[index].title ?? "",
              );
            },

            itemCount: homeCubit.articles.length,
          );
        },
      ),
    );
  }
}

String dummyImage =
    'https://images.theconversation.com/files/651621/original/file-20250226-32-jxjhmy.jpg?ixlib=rb-4.1.0&rect=0%2C0%2C5991%2C3997&q=20&auto=format&w=320&fit=clip&dpr=2&usm=12&cs=strip';
