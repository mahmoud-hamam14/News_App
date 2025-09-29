import 'package:flutter/material.dart';
import 'package:news_app_ui_setup/widgets/categore_list_view.dart';
import 'package:news_app_ui_setup/widgets/news_list_view_builder.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar( 
        centerTitle: true,
        elevation: 0, // عشان اشيل الظل اللي تحت الاب بار
        backgroundColor: Colors.transparent,
        title: const Row(
          mainAxisSize: MainAxisSize.min, // عشان اعمل ال Row في النص
          children: [
            Text(
              "News",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
            ),
            Text(
              "Cloud",
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                  color: Colors.orange),
            ),
          ],
        ),
      ),
      body: const Padding(
        padding: EdgeInsets.symmetric(
            horizontal: 16), // عشان اعمل Padding يمين وشمال

        child: CustomScrollView(
          physics: BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: CategoriesListView(),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 25,
              ),
            ),
            NewsListViewBuilder(
              category: 'general',
            ),
          ],
        ),
      ),
    );
  }
}
