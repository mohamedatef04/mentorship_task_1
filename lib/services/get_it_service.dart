import 'package:get_it/get_it.dart';
import 'package:smart_ahwa_manager_app/repos/order_repo/order_repo_impl.dart';

final getIt = GetIt.instance;
void initGetIt() {
  getIt.registerLazySingleton<OrderRepoImpl>(() => OrderRepoImpl());
}
