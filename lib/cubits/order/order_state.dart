part of 'order_cubit.dart';

@immutable
abstract class OrderState {}

class AddOrderInitial extends OrderState {}

class AddOrderSuccess extends OrderState {}

class AddOrderLoading extends OrderState {}

class AddOrderError extends OrderState {
  final String errorMessage;
  AddOrderError({required this.errorMessage});
}

class GetOrdersSuccess extends OrderState {
  final List<OrderModel> ordersList;
  GetOrdersSuccess({required this.ordersList});
}

class OrdersEmpty extends OrderState {}
