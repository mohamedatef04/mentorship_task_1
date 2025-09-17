import 'package:smart_ahwa_manager_app/models/order_model.dart';

abstract class OrderRepo {
  addOrder({required OrderModel orderModel});
  List<OrderModel> getOrders();
  Map<String, int> getTopBestSelleingOrders();
  int getTotalOrders();
  int getPendingOrders();
  int getCompletedOrders();
}
