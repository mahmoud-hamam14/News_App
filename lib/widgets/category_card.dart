import 'package:flutter/material.dart';
import 'package:news_app_ui_setup/models/category_model.dart';
import 'package:news_app_ui_setup/views/category_view.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key, required this.category});
  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // استخدم GestureDetector لالتقاط نقرات المستخدم
      onTap: () {
        Navigator.of(context).push(
          // التنقل إلى صفحة جديدة عند النقر
          MaterialPageRoute(
            builder: (context) {
              // بناء الصفحة الجديدة
              return CategoryView(
                category: category.categoryName,
              );
            },
          ),
        );
      },
      child: Container(
        height: 90,
        width: 170,
        decoration: BoxDecoration(
            image: DecorationImage(
                fit: BoxFit.fill,
                image:
                    AssetImage(category.image)), // هنا استخدمنا category.image
            borderRadius: BorderRadius.circular(8)),
        child: Center(
          child: Text(
            category.categoryName, // هنا استخدمنا category.categoryName
            style: const TextStyle(
                fontSize: 25, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
