import 'package:flutter/material.dart';

class SecondPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final data = ModalRoute.of(context)!.settings.arguments as Map;

    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Produk'),

        backgroundColor: Colors.blueAccent,
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,

        children: [
          Image.network(
            data['image'],

            width: 300,

            height: 200,

            fit: BoxFit.cover,
          ),

          SizedBox(height: 20),

          Text(
            data['name'],

            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 10),

          Text(
            "Rp ${data['price']}",

            style: TextStyle(
              fontSize: 20,
              color: Colors.green,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 20),

          Padding(
            padding: EdgeInsets.all(15),

            child: Text(data['desc'], textAlign: TextAlign.center),
          ),

          SizedBox(height: 30),

          ElevatedButton(
            child: Text("Kembali"),

            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
