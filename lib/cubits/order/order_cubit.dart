import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_ahwa_manager_app/models/order_model.dart';
import 'package:smart_ahwa_manager_app/repos/order_repo/order_repo.dart';

part 'order_state.dart';

class OrderCubit extends Cubit<OrderState> {
  OrderCubit(this.orderRepo) : super(AddOrderInitial());

  final OrderRepo orderRepo;

  void addOrder({required OrderModel orderModel}) {
    emit(AddOrderLoading());
    try {
      orderRepo.addOrder(orderModel: orderModel);
      emit(AddOrderSuccess());
    } catch (e) {
      emit(AddOrderError(errorMessage: e.toString()));
    }
  }

  void getOrders() {
    try {
      final ordersList = orderRepo.getOrders();
      if (ordersList.isEmpty) {
        emit(OrdersEmpty());
      } else {
        emit(GetOrdersSuccess(ordersList: ordersList));
      }
    } catch (e) {
      emit(AddOrderError(errorMessage: e.toString()));
    }
  }
}
