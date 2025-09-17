import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_ahwa_manager_app/cubits/order/order_cubit.dart';
import 'package:smart_ahwa_manager_app/cubits/bottom_nav_bar/bottom_nav_bar_cubit.dart';
import 'package:smart_ahwa_manager_app/cubits/orders_reports_cubit.dart';
import 'package:smart_ahwa_manager_app/repos/order_repo/order_repo_impl.dart';
import 'package:smart_ahwa_manager_app/services/get_it_service.dart';
import 'package:smart_ahwa_manager_app/views/add_order_view.dart';
import 'package:smart_ahwa_manager_app/views/home_view.dart';
import 'package:smart_ahwa_manager_app/views/orders_reports_view.dart';
import 'package:smart_ahwa_manager_app/widgets/custom_nav_bar.dart';

class MainHomeView extends StatefulWidget {
  const MainHomeView({super.key});

  @override
  State<MainHomeView> createState() => _MainHomeViewState();
}

class _MainHomeViewState extends State<MainHomeView> {
  List<Widget> views = [
    const HomeView(),
    const AddOrderView(),
    const OrdersReportsView(),
  ];
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => BottomNavBarCubit(),
        ),
        BlocProvider(
          create: (context) => OrderCubit(getIt.get<OrderRepoImpl>()),
        ),
        BlocProvider(
          create: (context) => OrdersReportsCubit(getIt.get<OrderRepoImpl>()),
        ),
      ],
      child: BlocConsumer<BottomNavBarCubit, BottomNavBarState>(
        listener: (context, state) {
          if (state is BottomNavBarIndexChanged) {
            // Handle index change if needed
          }
        },
        builder: (context, state) {
          return Scaffold(
            body: views[context.read<BottomNavBarCubit>().currentIndex],
            bottomNavigationBar: const CustomNavBar(),
          );
        },
      ),
    );
  }
}
