import 'package:flutter/material.dart';
import '../models/category.dart';
import '../models/product.dart';

// --- MOCK DATA (Data Contoh) ---
final List<Category> categories = [
  Category(name: 'Makanan', icon: Icons.fastfood, color: Colors.deepOrange.shade100),
  Category(name: 'Minuman', icon: Icons.local_drink, color: Colors.blue.shade100),
  Category(name: 'Elektronik', icon: Icons.devices, color: Colors.purple.shade100),
  Category(name: 'Fashion', icon: Icons.checkroom, color: Colors.green.shade100),
  Category(name: 'Rumah & Dapur', icon: Icons.home, color: Colors.brown.shade100),
];

final List<Product> allProducts = [
  // Makanan
  Product(id: 'p1', name: 'Burger Klasik', icon: Icons.fastfood, price: 5.99, categoryName: 'Makanan', description: 'Burger lezat dengan daging sapi premium, keju, dan sayuran segar.', rating: 4.5, reviews: 210),
  Product(id: 'p2', name: 'Pizza Pepperoni', icon: Icons.local_pizza, price: 12.99, categoryName: 'Makanan', description: 'Pizza gurih dengan saus tomat khas dan irisan pepperoni.', rating: 4.7, reviews: 350),
  Product(id: 'p3', name: 'Nasi Goreng Spesial', icon: Icons.rice_bowl, price: 7.50, categoryName: 'Makanan', description: 'Nasi goreng dengan bumbu rahasia dan topping melimpah.', rating: 4.2, reviews: 180),
  Product(id: 'p4', name: 'Salad Buah Segar', icon: Icons.apple, price: 6.20, categoryName: 'Makanan', description: 'Campuran buah-buahan segar pilihan dengan dressing yogurt.', rating: 4.8, reviews: 120),
  
  // Minuman
  Product(id: 'p5', name: 'Coca-Cola Dingin', icon: Icons.local_drink, price: 1.99, categoryName: 'Minuman', description: 'Minuman bersoda yang menyegarkan.', rating: 4.3, reviews: 90),
  Product(id: 'p6', name: 'Jus Jeruk Murni', icon: Icons.local_cafe, price: 3.99, categoryName: 'Minuman', description: 'Jus jeruk asli tanpa tambahan gula.', rating: 4.6, reviews: 150),
  Product(id: 'p7', name: 'Kopi Espresso', icon: Icons.coffee, price: 4.50, categoryName: 'Minuman', description: 'Kopi hitam pekat untuk semangat pagi Anda.', rating: 4.4, reviews: 200),
  Product(id: 'p8', name: 'Teh Hijau', icon: Icons.local_florist, price: 2.50, categoryName: 'Minuman', description: 'Teh hijau pilihan dengan aroma menenangkan.', rating: 4.1, reviews: 80),

  // Elektronik
  Product(id: 'p9', name: 'Laptop Gaming ASUS', icon: Icons.laptop, price: 1299.99, categoryName: 'Elektronik', description: 'Laptop performa tinggi untuk gaming dan kerja.', rating: 4.9, reviews: 500),
  Product(id: 'p10', name: 'Smartphone Samsung S23', icon: Icons.phone_android, price: 999.99, categoryName: 'Elektronik', description: 'Smartphone canggih dengan kamera resolusi tinggi.', rating: 4.7, reviews: 700),
  Product(id: 'p11', name: 'Headphone Noise Cancelling', icon: Icons.headphones, price: 250.00, categoryName: 'Elektronik', description: 'Headphone dengan fitur peredam bising terbaik.', rating: 4.6, reviews: 300),
  Product(id: 'p12', name: 'Kamera Mirrorless Sony', icon: Icons.camera_alt, price: 899.00, categoryName: 'Elektronik', description: 'Kamera profesional untuk hasil foto dan video memukau.', rating: 4.8, reviews: 420),
  
  // Fashion
  Product(id: 'p13', name: 'T-Shirt Katun Premium', icon: Icons.shopping_bag, price: 24.99, categoryName: 'Fashion', description: 'Kaos katun lembut dan nyaman untuk sehari-hari.', rating: 4.3, reviews: 180),
  Product(id: 'p14', name: 'Sneakers Olahraga', icon: Icons.shop_2, price: 79.99, categoryName: 'Fashion', description: 'Sepatu olahraga ringan dan stylish.', rating: 4.5, reviews: 250),
  Product(id: 'p15', name: 'Jeans Slim Fit', icon: Icons.person_outline, price: 59.99, categoryName: 'Fashion', description: 'Celana jeans modern dengan potongan slim fit.', rating: 4.2, reviews: 130),
  
  // Rumah & Dapur
  Product(id: 'p16', name: 'Blender Multifungsi', icon: Icons.blender, price: 89.00, categoryName: 'Rumah & Dapur', description: 'Blender canggih untuk membuat jus dan smoothie.', rating: 4.4, reviews: 100),
  Product(id: 'p17', name: 'Set Alat Masak Anti Lengket', icon: Icons.kitchen, price: 120.00, categoryName: 'Rumah & Dapur', description: 'Set peralatan masak lengkap dengan lapisan anti lengket.', rating: 4.7, reviews: 160),
];

// Banner untuk Carousel
final List<String> promoBanners = [
  'https://placehold.co/600x400/009688/FFFFFF?text=Diskon+Sepatu', // Mengganti URL Unsplash
  'https://placehold.co/600x400/FFC107/000000?text=Promo+Mebel', // Mengganti URL Unsplash
  'https://placehold.co/600x400/9C27B0/FFFFFF?text=Gadget+Terbaru', // Mengganti URL Unsplash
  'https://placehold.co/600x400/4CAF50/FFFFFF?text=Fashion+Sale', // Mengganti URL Unsplash
];