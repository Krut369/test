import 'package:get/get.dart';
import 'package:asint/features/mesh_screener/data/datasources/mesh_screener_local_datasource.dart';
import 'package:asint/features/mesh_screener/data/repositories/mesh_screener_repository_impl.dart';
import '../presentation/controllers/mesh_screener_controller.dart';

class MeshScreenerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MeshScreenerController>(
      () => MeshScreenerController(
        MeshScreenerRepositoryImpl(
          localDataSource: MeshScreenerLocalDataSourceImpl(),
        ),
      ),
    );
  }
}
