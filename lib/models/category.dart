import 'package:flutter/material.dart';

class Category {
  final String name;
  final IconData icon; // Menggunakan IconData
  final Color color; // Warna untuk latar belakang kategori card

  Category({
    required this.name,
    required this.icon,
    this.color = Colors.blueGrey, // Warna default
  });
}