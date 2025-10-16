import 'package:flutter/material.dart';

class Product {
  final int id;
  final String title;
  final String price;
  final Color color;
  final String imageUrl;
  final String description;
  final String category; // <-- TAMBAHKAN INI

  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.color,
    required this.imageUrl,
    required this.description,
    required this.category, // <-- TAMBAHKAN INI
  });
}

// Data dummy diperbarui dengan kategori.
final List<Product> dummyProducts = [
  Product(
    id: 0,
    title: 'Tas Sekolah Keren',
    price: 'Rp 250.000',
    color: Colors.deepPurple,
    imageUrl: 'assets/images/tas_sekolah.webp',
    description:
        'Tas sekolah dengan desain modern dan banyak kantong penyimpanan.',
    category: 'Tas',
  ),
  Product(
    id: 1,
    title: 'Keyboard Gaming',
    price: 'Rp 450.000',
    color: Colors.teal,
    imageUrl: 'assets/images/keyboard.jpg',
    description:
        'Keyboard mekanikal dengan lampu RGB untuk pengalaman gaming maksimal.',
    category: 'Elektronik',
  ),
  Product(
    id: 2,
    title: 'Jersey Real Madrid',
    price: 'Rp 320.000',
    color: Colors.grey.shade300,
    imageUrl: 'assets/images/baju_real_madrid.webp',
    description:
        'Jersey original Real Madrid musim terbaru, bahan menyerap keringat.',
    category: 'Jersey',
  ),
  Product(
    id: 3,
    title: 'Sepatu Lari',
    price: 'Rp 550.000',
    color: Colors.indigo,
    imageUrl: 'assets/images/sepatu_lari.jpg',
    description:
        'Sepatu lari yang ringan dan nyaman untuk olahraga sehari-hari.',
    category: 'Sepatu',
  ),
  Product(
    id: 4,
    title: 'Jam Tangan Digital',
    price: 'Rp 180.000',
    color: Colors.pink,
    imageUrl: 'assets/images/jam_tangan.webp',
    description:
        'Jam tangan digital dengan fitur stopwatch dan alarm, tahan air.',
    category: 'Aksesoris',
  ),
  Product(
    id: 5,
    title: 'Jersey Barcelona',
    price: 'Rp 315.000',
    color: Colors.cyan,
    imageUrl: 'assets/images/baju_barca.jpg',
    description: 'Jersey kandang FC Barcelona, kualitas premium.',
    category: 'Jersey',
  ),
  Product(
    id: 6,
    title: 'Gaming Earphone',
    price: 'Rp 210.000',
    color: Colors.red.shade400,
    imageUrl: 'assets/images/earphone.jpg',
    description: 'Earphone dengan kualitas suara jernih dan bass yang kuat.',
    category: 'Elektronik',
  ),
  Product(
    id: 7,
    title: 'Rubik 3x3',
    price: 'Rp 85.000',
    color: Colors.orange,
    imageUrl: 'assets/images/rubik.jpeg',
    description:
        'Kubus rubik 3x3 original, putaran lancar dan tidak mudah macet.',
    category: 'Mainan',
  ),
  Product(
    id: 8,
    title: 'Jersey Timnas',
    price: 'Rp 295.000',
    color: Colors.red.shade800,
    imageUrl: 'assets/images/baju_timnas.png',
    description: 'Dukung garuda dengan jersey Timnas Indonesia terbaru!',
    category: 'Jersey',
  ),
  Product(
    id: 9,
    title: 'Tas Ransel Biru',
    price: 'Rp 225.000',
    color: Colors.blueGrey,
    imageUrl: 'assets/images/tas_sekolah1.jpg',
    description:
        'Tas ransel kasual berwarna biru, cocok untuk kuliah atau bepergian.',
    category: 'Tas',
  ),
];
