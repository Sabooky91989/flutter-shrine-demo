import 'package:flutter/material.dart';
import 'colors.dart';
import 'model/product.dart';

class CategoryMenuPage extends StatelessWidget {
  final Category currentCategory;
  final ValueChanged<Category> onCategoryTap;

  const CategoryMenuPage({
    super.key,
    required this.currentCategory,
    required this.onCategoryTap,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        color: kShrinePink100,
        padding: const EdgeInsets.only(top: 40.0),
        child: ListView(
          children: Category.values.map((Category c) {
            final categoryName = c.toString().replaceAll('Category.', '').toUpperCase();
            return GestureDetector(
              onTap: () => onCategoryTap(c),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: Text(
                  categoryName,
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color: c == currentCategory
                        ? kShrineBrown900
                        : kShrineBrown900.withAlpha(153),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
