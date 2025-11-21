import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/order_cubit.dart';
import '../widgets/menu_card.dart';
import '../models/menu_model.dart';
import 'order_summary_page.dart';

class OrderHomePage extends StatelessWidget {
  OrderHomePage({super.key});

  final sampleMenu = [
    MenuModel(name: "Nasi Goreng", price: 20000, category: "Makanan"),
    MenuModel(name: "Mie Ayam", price: 15000, category: "Makanan"),
    MenuModel(name: "Es Teh", price: 5000, category: "Minuman"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Menu Warung")),
      body: ListView(
        children: sampleMenu
            .map((e) => MenuCard(
                menu: e,
                onTap: () => context.read<OrderCubit>().addItem(e)))
            .toList(),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.shopping_cart),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => OrderSummaryPage()),
          );
        },
      ),
    );
  }
}
