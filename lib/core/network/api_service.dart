import 'package:dio/dio.dart';
import '../../features/mesh_screener/data/models/mesh_screener_model.dart';
import '../../features/mesh_screener/data/models/material_list_model.dart';
import '../../features/mesh_screener/data/models/mech_screener_db_model.dart';
import '../../features/mesh_screener/data/models/mech_571_db_model.dart';

class ApiService {
  final Dio dio;
  final String baseUrl;

  ApiService(this.dio, {this.baseUrl = "https://api.example.com/"});

  Future<List<MechScreenerModel>> getProcessUnits() async {
    final response = await dio.get("${baseUrl}process-units");
    return (response.data as List).map((e) => MechScreenerModel.fromJson(e)).toList();
  }

  Future<List<MaterialListModel>> getMaterials() async {
    final response = await dio.get("${baseUrl}materials");
    return (response.data as List).map((e) => MaterialListModel.fromJson(e)).toList();
  }

  Future<List<MechScreenerDb>> getMechScreenerDB() async {
    final response = await dio.get("${baseUrl}mesh-screener-db");
    return (response.data as List).map((e) => MechScreenerDb.fromJson(e)).toList();
  }

  Future<List<Mech571Db>> getMech571DB() async {
    final response = await dio.get("${baseUrl}mech-571-db");
    return (response.data as List).map((e) => Mech571Db.fromJson(e)).toList();
  }
}
