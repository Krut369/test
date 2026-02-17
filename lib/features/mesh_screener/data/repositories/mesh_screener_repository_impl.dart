import '../../data/datasources/mesh_screener_local_datasource.dart';
import '../../data/models/mesh_screener_model.dart';
import '../../data/models/mech_screener_db_model.dart';
import '../../data/models/mesh_screener_result_model.dart';
import '../../data/models/mech_571_db_model.dart';
import '../../data/models/material_list_model.dart';
import '../../domain/repositories/mesh_screener_repository.dart';

class MeshScreenerRepositoryImpl implements MeshScreenerRepository {
  final MeshScreenerLocalDataSource localDataSource;

  MeshScreenerRepositoryImpl({required this.localDataSource});

  @override
  Future<List<MechScreenerModel>> getProcessUnits() {
    return localDataSource.getProcessUnits();
  }

  @override
  Future<List<MechScreenerDb>> getMechScreenerDB() {
    return localDataSource.getMechScreenerDB();
  }

  @override
  Future<List<Mech571Db>> getMech571DB() {
    return localDataSource.getMech571DB();
  }

  @override
  Future<List<MaterialListModel>> getMaterials() {
    return localDataSource.getMaterials();
  }

  @override
  Future<bool> saveResult(MechScreenerResultModel result) {
    return localDataSource.saveResult(result);
  }
}
