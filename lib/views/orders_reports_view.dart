import 'package:flutter/material.dart';
import 'package:smart_ahwa_manager_app/widgets/top_selling_drinks_widget.dart';
import 'package:smart_ahwa_manager_app/widgets/total_orders_served_widget.dart';

class OrdersReportsView extends StatelessWidget {
  const OrdersReportsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Orders Reports',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
      ),
      body: const SizedBox(
        width: double.infinity,
        child: Padding(
          padding: EdgeInsets.all(8.0),
          child: Column(
            spacing: 20,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Top Selling Drinks',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
              ),
              TopSellingDrinksWidget(),

              TotalOrdersServerdWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
