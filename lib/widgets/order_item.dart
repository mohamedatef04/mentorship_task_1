import 'package:flutter/material.dart';
import 'package:smart_ahwa_manager_app/models/order_model.dart';

class OrderItem extends StatefulWidget {
  const OrderItem({
    super.key,
    required this.orderModel,
  });
  final OrderModel orderModel;

  @override
  State<OrderItem> createState() => _OrderItemState();
}

class _OrderItemState extends State<OrderItem> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Card(
        child: ListTile(
          leading: const CircleAvatar(
            radius: 40,
            backgroundImage: AssetImage(
              'assets/images/cup.jpg',
            ),
          ),
          title: Text(
            widget.orderModel.customerName,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          subtitle: Text(
            '${widget.orderModel.drinkType} - ${widget.orderModel.notes}',
            style: const TextStyle(fontSize: 16),
          ),
          trailing: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: widget.orderModel.status == 'Pending'
                  ? Colors.white
                  : Colors.green,
            ),
            onPressed: () {
              setState(() {
                widget.orderModel.status == 'Pending'
                    ? widget.orderModel.status = 'completed'
                    : widget.orderModel.status = 'completed';
              });
            },
            child: widget.orderModel.status == 'Pending'
                ? const Text('Pending')
                : const Icon(Icons.check, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
