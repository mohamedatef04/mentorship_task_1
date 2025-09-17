import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_ahwa_manager_app/cubits/order/order_cubit.dart';
import 'package:smart_ahwa_manager_app/models/order_model.dart';
import 'package:smart_ahwa_manager_app/widgets/custom_text_form_field.dart';
import 'package:smart_ahwa_manager_app/widgets/show_snak_bar.dart';

class AddOrderView extends StatefulWidget {
  const AddOrderView({super.key});

  @override
  State<AddOrderView> createState() => _AddOrderScreenState();
}

class _AddOrderScreenState extends State<AddOrderView> {
  TextEditingController customerNameController = TextEditingController();
  TextEditingController orderDetailsController = TextEditingController();
  TextEditingController notesController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'Add New Order',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Form(
          key: formKey,
          autovalidateMode: autovalidateMode,
          child: Column(
            spacing: 20,
            children: [
              CustomTextFormField(
                controller: customerNameController,
                hintText: 'Customer Name',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter customer name';
                  }
                  return null;
                },
              ),
              CustomTextFormField(
                controller: orderDetailsController,
                hintText: 'Order Details',
                maxLines: 5,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter order details';
                  }
                  return null;
                },
              ),
              CustomTextFormField(
                controller: notesController,
                hintText: 'Notes',
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter notes';
                  }
                  return null;
                },
              ),

              BlocConsumer<OrderCubit, OrderState>(
                listener: (context, state) {
                  if (state is AddOrderSuccess) {
                    showSnakBar(context, message: 'Order added successfully');
                    customerNameController.clear();
                    orderDetailsController.clear();
                    notesController.clear();
                  } else if (state is AddOrderError) {
                    showSnakBar(context, message: state.errorMessage);
                  }
                },
                builder: (context, state) {
                  return ElevatedButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        formKey.currentState!.save();
                        context.read<OrderCubit>().addOrder(
                          orderModel: OrderModel(
                            customerName: customerNameController.text,
                            drinkType: orderDetailsController.text,
                            notes: notesController.text,
                          ),
                        );
                      } else {
                        setState(() {
                          autovalidateMode = AutovalidateMode.always;
                        });
                      }
                    },
                    child: state is AddOrderLoading
                        ? const Center(
                            child: CircularProgressIndicator(),
                          )
                        : const Text('Submit Order'),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
