import 'package:get/get.dart';
import 'package:getx_app/src/features/auth/data/repositories/auth_repository_impl.dart';

import 'package:getx_app/src/features/auth/presentation/controllers/auth_controller.dart';

class AppBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(
      () => AuthController(repository: AuthRepositoryImpl()),
    );
  }
}
