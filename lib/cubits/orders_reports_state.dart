part of 'orders_reports_cubit.dart';

@immutable
abstract class OrdersReportsState {}

class OrdersReportsInitial extends OrdersReportsState {}

class GetAllOrdersNumber extends OrdersReportsState {
  final int totalOrders;
  final int totalServedOrders;
  final int totalPendingOrders;
  final Map<String, int> popularDrinks;

  GetAllOrdersNumber({
    required this.totalOrders,
    required this.totalServedOrders,
    required this.totalPendingOrders,
    required this.popularDrinks,
  });
}
