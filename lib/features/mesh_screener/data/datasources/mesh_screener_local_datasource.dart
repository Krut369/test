import 'dart:convert';
import 'package:flutter/services.dart';
import '../../../../core/constants/json_paths.dart';
import '../models/mesh_screener_model.dart';
import '../models/mech_screener_db_model.dart';
import '../models/mesh_screener_result_model.dart';
import '../models/mech_571_db_model.dart';
import '../models/material_list_model.dart';

abstract class MeshScreenerLocalDataSource {
  Future<List<MechScreenerModel>> getProcessUnits();
  Future<List<MechScreenerDb>> getMechScreenerDB();
  Future<List<Mech571Db>> getMech571DB();
  Future<List<MaterialListModel>> getMaterials();
  Future<bool> saveResult(MechScreenerResultModel result);
}

class MeshScreenerLocalDataSourceImpl implements MeshScreenerLocalDataSource {
  static final List<MechScreenerResultModel> _mockDb = [];

  @override
  Future<List<MechScreenerModel>> getProcessUnits() async {
    final val = await rootBundle.loadString(JsonPath.jsonPathMechScreenerDropDown);
    final decoded = json.decode(val) as List;
    return decoded.map((e) => MechScreenerModel.fromJson(e)).toList();
  }

  @override
  Future<List<MechScreenerDb>> getMechScreenerDB() async {
    final val = await rootBundle.loadString(JsonPath.jsonPathMechScreenerDB);
    final decoded = json.decode(val) as List;
    return decoded.map((e) => MechScreenerDb.fromJson(e)).toList();
  }

  @override
  Future<List<Mech571Db>> getMech571DB() async {
    final val = await rootBundle.loadString(JsonPath.jsonPathMech571ScreenerDB);
    final decoded = json.decode(val) as List;
    return decoded.map((e) => Mech571Db.fromJson(e)).toList();
  }

  @override
  Future<List<MaterialListModel>> getMaterials() async {
    final val = await rootBundle.loadString(JsonPath.jsonPathMechScreenerMaterialDropDown);
    final decoded = json.decode(val) as List;
    return decoded.map((e) => MaterialListModel.fromJson(e)).toList();
  }

  @override
  Future<bool> saveResult(MechScreenerResultModel result) async {
    _mockDb.add(result);
    return true;
  }
}
