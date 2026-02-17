import '../../data/models/mesh_screener_model.dart';
import '../../data/models/mech_screener_db_model.dart';
import '../../data/models/mesh_screener_result_model.dart';
import '../../data/models/mech_571_db_model.dart';
import '../../data/models/material_list_model.dart';

abstract class MeshScreenerRepository {
  Future<List<MechScreenerModel>> getProcessUnits();
  Future<List<MechScreenerDb>> getMechScreenerDB();
  Future<List<Mech571Db>> getMech571DB();
  Future<List<MaterialListModel>> getMaterials();
  Future<bool> saveResult(MechScreenerResultModel result);
}
