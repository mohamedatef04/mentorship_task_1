class OrderModel {
  final String customerName;
  final String drinkType;
  final String notes;
  String status;
  OrderModel({
    required this.customerName,
    required this.drinkType,
    required this.notes,
    this.status = 'Pending',
  });
}
