import 'package:flutter/material.dart';
import 'package:news_app_ui_setup/models/category_model.dart';
import 'package:news_app_ui_setup/widgets/category_card.dart';

class CategoriesListView extends StatelessWidget {
  const CategoriesListView({
    super.key,
  });

  final List<CategoryModel> categorys = const [
    CategoryModel(image: 'assets/entertaiment1.jpg', categoryName: 'Entertainment'),
    CategoryModel(image: 'assets/science1.jpg', categoryName: 'Science'),
    CategoryModel(image: 'assets/technology1.jpeg', categoryName: 'Technology'),
    CategoryModel(image: 'assets/health1.webp', categoryName: 'Health'),
    CategoryModel(image: 'assets/technology.jpeg', categoryName: 'General'),
    CategoryModel(image: 'assets/business1.jpg', categoryName: 'Business'),
    CategoryModel(image: 'assets/sport1.jpg', categoryName: 'Football'),
  ];
  
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90,
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: categorys.length, // عدد العناصر في القائمة
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(right: 12),
              child: CategoryCard(
                category:
                    categorys[index], // تمرير العنصر الحالي إلى CategoryCard
              ),
            );
          }),
    );
  }
}
