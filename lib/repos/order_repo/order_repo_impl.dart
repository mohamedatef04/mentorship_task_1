import 'package:smart_ahwa_manager_app/models/order_model.dart';
import 'package:smart_ahwa_manager_app/repos/order_repo/order_repo.dart';

class OrderRepoImpl implements OrderRepo {
  List<OrderModel> orders = [];
  @override
  addOrder({required OrderModel orderModel}) {
    orders.add(orderModel);
  }

  @override
  List<OrderModel> getOrders() {
    return orders;
  }

  @override
  int getTotalOrders() {
    return orders.length;
  }

  @override
  int getCompletedOrders() {
    int totalServedOrders = 0;

    for (var element in orders) {
      if (element.status == 'completed') {
        totalServedOrders++;
      }
    }
    return totalServedOrders;
  }

  @override
  int getPendingOrders() {
    int totalPendingOrders = 0;

    for (var element in orders) {
      if (element.status == 'Pending') {
        totalPendingOrders++;
      }
    }
    return totalPendingOrders;
  }

  @override
  Map<String, int> getTopBestSelleingOrders() {
    final Map<String, int> drinksCount = {};
    for (var order in orders) {
      drinksCount[order.drinkType] = (drinksCount[order.drinkType] ?? 0) + 1;
    }

    // نعمل sort descending
    final sortedEntries = drinksCount.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    // نحولها تاني لـ Map مرتب
    return Map.fromEntries(sortedEntries);
  }
}
