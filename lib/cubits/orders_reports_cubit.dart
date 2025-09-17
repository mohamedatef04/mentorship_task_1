import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_ahwa_manager_app/repos/order_repo/order_repo.dart';

part 'orders_reports_state.dart';

class OrdersReportsCubit extends Cubit<OrdersReportsState> {
  OrdersReportsCubit(this.orderRepo) : super(OrdersReportsInitial());

  final OrderRepo orderRepo;
  void getTotalOrders() {
    try {
      final totalOrders = orderRepo.getTotalOrders();
      final totalServedOrders = orderRepo.getCompletedOrders();
      final totalPendingOrders = orderRepo.getPendingOrders();
      final popularDrinks = orderRepo.getTopBestSelleingOrders();
      emit(
        GetAllOrdersNumber(
          totalOrders: totalOrders,
          totalServedOrders: totalServedOrders,
          totalPendingOrders: totalPendingOrders,
          popularDrinks: popularDrinks,
        ),
      );
    } catch (e) {
      emit(OrdersReportsInitial());
    }
  }
}
