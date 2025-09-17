import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_ahwa_manager_app/cubits/order/order_cubit.dart';
import 'package:smart_ahwa_manager_app/widgets/order_item.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    context.read<OrderCubit>().getOrders();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'Smart Ahwa Manager',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
      ),
      body: BlocBuilder<OrderCubit, OrderState>(
        builder: (context, state) {
          if (state is GetOrdersSuccess) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListView.builder(
                itemCount: state.ordersList.length,
                itemBuilder: (context, index) {
                  return OrderItem(
                    orderModel: state.ordersList[index],
                  );
                },
              ),
            );
          } else if (state is OrdersEmpty) {
            return const Center(
              child: Text(
                'No orders yet. Please add an order.',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
              ),
            );
          } else if (state is AddOrderError) {
            return Center(
              child: Text(state.errorMessage),
            );
          }
          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      ),
    );
  }
}
