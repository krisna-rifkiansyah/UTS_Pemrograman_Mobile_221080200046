import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/category.dart';
import '../models/product.dart';
import '../data/mock_data.dart';
import '../providers/cart_model.dart';
import '../providers/favorites_model.dart';
import '../widgets/product_card.dart';

class ProductListScreen extends StatelessWidget {
  final Category category;
  const ProductListScreen({Key? key, required this.category}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<Product> products = allProducts
        .where((product) => product.categoryName == category.name)
        .toList();
        
    return Consumer<FavoritesModel>(
      builder: (context, favorites, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text(
              category.name,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            backgroundColor: category.color.withOpacity(0.3), // AppBar dengan warna kategori
          ),
          body: products.isEmpty
              ? Center(
                  child: Text(
                    'Belum ada produk untuk kategori ini.',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                )
              : GridView.builder(
                  padding: const EdgeInsets.all(12.0),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12.0,
                    mainAxisSpacing: 12.0,
                    childAspectRatio: 0.58, // DIUBAH: Memberi ruang lebih tinggi untuk card (dari 0.62)
                  ),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    final product = products[index];
                    final isFavorite = favorites.isFavorite(product);

                    return ProductCard(
                      product: product,
                      isFavorite: isFavorite,
                      onFavoritePressed: () {
                        favorites.toggleFavorite(product);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(isFavorite ? '${product.name} dihapus dari favorit' : '${product.name} ditambahkan ke favorit'),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                      onAddToCartPressed: () {
                        Provider.of<CartModel>(context, listen: false).add(product);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${product.name} ditambahkan ke keranjang'),
                            duration: const Duration(seconds: 1),
                            action: SnackBarAction(
                              label: 'Lihat Keranjang',
                              onPressed: () {
                                // Navigasi ke halaman keranjang
                                // (Untuk aplikasi multi-halaman seperti ini, lebih baik pakai Navigasi utama)
                                // Sementara kita bisa arahkan ke halaman CartScreen langsung
                                // Atau lebih baik lagi, beritahu MainNavigationScreen untuk ganti tab
                                // Untuk demo ini, kita biarkan saja.
                              },
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
        );
      },
    );
  }
}