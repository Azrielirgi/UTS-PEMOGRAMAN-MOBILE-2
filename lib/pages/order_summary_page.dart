import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/order_cubit.dart';

class OrderSummaryPage extends StatelessWidget {
  const OrderSummaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ringkasan Pesanan")),
      body: BlocBuilder<OrderCubit, OrderState>(
        builder: (context, state) {
          return Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Total: Rp ${state.total}"),
                Text("Diskon: Rp ${state.discount}"),
                SizedBox(height: 12),
                Text("Total Akhir: Rp ${state.finalTotal}",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              ],
            ),
          );
        },
      ),
    );
  }
}
  