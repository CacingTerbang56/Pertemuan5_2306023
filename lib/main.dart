import 'package:flutter/material.dart';
import 'second_page.dart';
import 'home_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  // membuat data produk
  final String name = "Produk 1";
  final int price = 10000;
  final String imageUrl = "https://picsum.photos/200/300";
  final String description = "Deskripsi produk pertama";

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(
          name: name,
          price: price,
          imageUrl: imageUrl,
          description: description,
        ),
        '/second': (context) => SecondPage(),
      },
    );
  }
}
