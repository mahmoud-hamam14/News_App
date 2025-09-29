// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:news_app_ui_setup/models/article_model.dart';
// import 'package:news_app_ui_setup/service/news_service.dart';
// import 'package:news_app_ui_setup/widgets/news_tile.dart';

// class NewsListView extends StatefulWidget {
//   // Changed to StatefulWidget
//   const NewsListView({
//     super.key,
//   });

//   @override
//   State<NewsListView> createState() => _NewsListViewState();
// }

// class _NewsListViewState extends State<NewsListView> {
//   List<ArticleModel> articles = []; // Changed to a list of ArticleModel

//   bool isLoading = true; // Loading state

//   @override
//   void initState() {
//     // Override initState to fetch news
//     super.initState();
//     getGeneralNews(); // Call the method to fetch news
//   }

//   Future<void> getGeneralNews() async {
//     // Method to fetch news
//     articles =
//         await NewsService(Dio()).getNews(); // Fetch news and assign to articles
//     isLoading = false;

//     setState(() {});
//   }

//   @override
//   Widget build(BuildContext context) {
//     return isLoading
//         ? const SliverToBoxAdapter(
//             child: Center(child: CircularProgressIndicator()))
//         : SliverList(
//             delegate: SliverChildBuilderDelegate(
//               childCount: articles.length, // Use the length of articles
//               (context, index) {
//                 return Padding(
//                   padding: const EdgeInsets.only(bottom: 20),
//                   child: NewsTile(
//                     articleModel:
//                         articles[index], // Pass the article to NewsTile
//                   ),
//                 );
//               },
//             ),
//           );
//   }
// }
