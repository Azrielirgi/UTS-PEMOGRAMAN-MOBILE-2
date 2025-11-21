import 'package:flutter/material.dart';
import '../models/menu_model.dart';

class MenuCard extends StatelessWidget {
  final MenuModel menu;
  final VoidCallback onTap;

  const MenuCard({super.key, required this.menu, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(menu.name),
        subtitle: Text("Rp ${menu.price}"),
        trailing: Icon(Icons.add),
        onTap: onTap,
      ),
    );
  }
}
