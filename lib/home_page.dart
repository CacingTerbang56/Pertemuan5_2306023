import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  //inisialisasi data produk
  final String name;
  final int price;
  final String imageUrl;
  final String description;

  //contrastor untuk menerima data produk
  HomePage({
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Halaman Pertama'),
        backgroundColor: const Color.fromARGB(255, 147, 237, 4),
      ),
      body: Column(
        children: [
          Image.network(imageUrl, width: 300, height: 200, fit: BoxFit.cover),
          Text(
            name,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
          ),
          Text(
            price.toString(),
            style: TextStyle(
              color: Colors.green,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(
                context,

                '/second',

                arguments: {
                  'name': name,
                  'price': price,
                  'image': imageUrl,
                  'desc': description,
                },
              );
            },

            child: Text("Lihat Detail"),
          ),
        ],
      ),
    );
  }
}
