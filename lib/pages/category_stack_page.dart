import 'package:flutter/material.dart';

class CategoryStackPage extends StatelessWidget {
  const CategoryStackPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Kategori Menu")),
      body: Stack(
        children: [
          Container(color: Colors.orange, height: 150),
          Positioned(
            top: 50,
            left: 20,
            child: Text(
              "Makanan",
              style: TextStyle(fontSize: 24, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
