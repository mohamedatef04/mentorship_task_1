import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_ahwa_manager_app/cubits/orders_reports_cubit.dart';

class TopSellingDrinksWidget extends StatelessWidget {
  const TopSellingDrinksWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrdersReportsCubit, OrdersReportsState>(
      builder: (context, state) {
        if (state is GetAllOrdersNumber) {
          final drinks = state.popularDrinks.entries.toList();

          if (drinks.isEmpty) {
            return const Card(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  'No orders yet.',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            );
          }

          return Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 10),
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(drinks.length, (index) {
                  final drink = drinks[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Text(
                      '${index + 1}. ${drink.key} - ${drink.value} orders',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                      ),
                    ),
                  );
                }),
              ),
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
