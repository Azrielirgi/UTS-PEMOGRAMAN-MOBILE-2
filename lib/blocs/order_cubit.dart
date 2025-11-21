import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/menu_model.dart';

class OrderState {
  final List<MenuModel> items;
  final int total;
  final int discount;
  final int finalTotal;

  OrderState({
    required this.items,
    required this.total,
    required this.discount,
    required this.finalTotal,
  });

  OrderState.initial()
      : items = [],
        total = 0,
        discount = 0,
        finalTotal = 0;

  OrderState copyWith({
    List<MenuModel>? items,
    int? total,
    int? discount,
    int? finalTotal,
  }) {
    return OrderState(
      items: items ?? this.items,
      total: total ?? this.total,
      discount: discount ?? this.discount,
      finalTotal: finalTotal ?? this.finalTotal,
    );
  }
}

class OrderCubit extends Cubit<OrderState> {
  OrderCubit() : super(OrderState.initial());

  void addItem(MenuModel item) {
    final updatedItems = [...state.items, item];
    final updatedTotal = updatedItems.fold(0, (sum, item) => sum + item.price);

    final discount = _calculateDiscount(updatedTotal);
    final finalTotal = updatedTotal - discount;

    emit(state.copyWith(
      items: updatedItems,
      total: updatedTotal,
      discount: discount,
      finalTotal: finalTotal,
    ));
  }

  int _calculateDiscount(int amount) {
    if (amount > 50000) return (amount * 0.1).toInt(); // 10%
    if (amount > 30000) return (amount * 0.05).toInt(); // 5%
    return 0;
  }
}
