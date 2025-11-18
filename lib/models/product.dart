import 'package:flutter/material.dart';

class Product {
  final String id;
  final String name;
  final IconData icon; // Menggunakan IconData
  final double price;
  final String categoryName;
  final String description; // Deskripsi produk lebih detail
  final double rating; // Rating produk
  final int reviews; // Jumlah ulasan

  Product({
    required this.id,
    required this.name,
    required this.icon,
    required this.price,
    required this.categoryName,
    this.description = 'Deskripsi singkat produk ini.',
    this.rating = 4.0, // Default rating
    this.reviews = 100, // Default reviews
  });

  @override
  bool operator ==(Object other) => other is Product && other.id == id;
  @override
  int get hashCode => id.hashCode;
}