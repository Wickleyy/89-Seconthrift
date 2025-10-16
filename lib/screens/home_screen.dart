import 'package:flutter/material.dart';
import 'package:secondstuff_app/models/product_model.dart';
import 'package:secondstuff_app/screens/detail_screen.dart';
import 'package:secondstuff_app/widgets/app_drawer.dart';
import 'package:secondstuff_app/widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int? _selectedIndex;

  // State untuk menyimpan kategori yang sedang aktif
  String _selectedCategory = 'Semua';

  // Daftar kategori yang akan ditampilkan. 'Semua' ditambahkan secara manual.
  final List<String> _categories = [
    'Semua',
    ...dummyProducts.map((p) => p.category).toSet().toList()
  ];

  @override
  Widget build(BuildContext context) {
    // Logika untuk memfilter produk berdasarkan kategori yang dipilih
    final List<Product> filteredProducts = _selectedCategory == 'Semua'
        ? dummyProducts
        : dummyProducts.where((p) => p.category == _selectedCategory).toList();

    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(title: const Text('89 secondstuff')),
      body: SafeArea(
        child: Column(
          children: [
            // Widget untuk menampilkan pilihan kategori
            _buildCategoryChips(),

            // Grid produk yang sudah difilter
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  int crossAxisCount = (constraints.maxWidth < 600) ? 2 : 4;

                  return GridView.builder(
                    padding: const EdgeInsets.all(12.0),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 12.0,
                      mainAxisSpacing: 12.0,
                      childAspectRatio: 0.75,
                    ),
                    itemCount: filteredProducts.length,
                    itemBuilder: (context, index) {
                      final product = filteredProducts[index];
                      final isSelected = _selectedIndex == product.id;

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            if (isSelected) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      DetailScreen(product: product),
                                ),
                              );
                            } else {
                              _selectedIndex = product.id;
                            }
                          });
                        },
                        child: ProductCard(
                          product: product,
                          isSelected: isSelected,
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget terpisah untuk membuat barisan chip kategori
  Widget _buildCategoryChips() {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          final isSelected = category == _selectedCategory;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: ChoiceChip(
              label: Text(category),
              selected: isSelected,
              onSelected: (selected) {
                if (selected) {
                  setState(() {
                    _selectedCategory = category;
                    _selectedIndex =
                        null; // Reset pilihan item saat ganti kategori
                  });
                }
              },
              backgroundColor: Theme.of(context).cardColor,
              selectedColor: Theme.of(context).colorScheme.primary,
              labelStyle: TextStyle(
                fontWeight: FontWeight.bold,
                color: isSelected
                    ? Theme.of(context).colorScheme.onPrimary
                    : Theme.of(context).textTheme.bodyLarge?.color,
              ),
            ),
          );
        },
      ),
    );
  }
}
