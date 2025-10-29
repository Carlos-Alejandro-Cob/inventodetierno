import 'package:flutter/material.dart';
import '../../models/category_model.dart';

class CategoryCarousel extends StatelessWidget {
  final List<Category> categories;
  final String? selectedCategoryId;
  final Function(String?) onCategorySelected;

  const CategoryCarousel({
    super.key,
    required this.categories,
    this.selectedCategoryId,
    required this.onCategorySelected,
  });

  // Paleta de colores pastel, cálidos y suaves
  static const Color _textColor = Color(0xFF7F5539);
  static const Color _accentColor = Color(0xFFB08968);
  static const Color _cardBackgroundColor = Colors.white;

  @override
  Widget build(BuildContext context) {
    // Añadimos la categoría "Todos" al principio
    final allCategories = [
      const Category(
        id: 'all',
        name: 'Todos',
        imageUrl:
            'https://picsum.photos/id/1/200/200', // Imagen genérica para "Todos"
      ),
      ...categories,
    ];

    return Container(
      height: 120,
      color: Theme.of(context).scaffoldBackgroundColor,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
        itemCount: allCategories.length,
        itemBuilder: (context, index) {
          final category = allCategories[index];
          final isSelected =
              selectedCategoryId == category.id ||
              (selectedCategoryId == null && category.id == 'all');

          return GestureDetector(
            onTap: () =>
                onCategorySelected(category.id == 'all' ? null : category.id),
            child: Container(
              width: 80,
              margin: const EdgeInsets.symmetric(horizontal: 4.0),
              decoration: BoxDecoration(
                color: _cardBackgroundColor,
                borderRadius: BorderRadius.circular(12.0),
                border: isSelected
                    ? Border.all(color: _accentColor, width: 2.0)
                    : null,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8.0),
                    child: Image.network(
                      category.imageUrl,
                      height: 50,
                      width: 50,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        height: 50,
                        width: 50,
                        color: Colors.grey[200],
                        child: const Icon(
                          Icons.image_not_supported_outlined,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    category.name,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: _textColor,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.w500,
                      fontSize: 12,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
