import 'package:hive/hive.dart';
part 'mesh_screener_result_model.g.dart';


@HiveType(typeId: 9)
class MechScreenerResultModel extends HiveObject {
  @HiveField(0)
  String? id;
  @HiveField(1)
  String? typeOfProcessUnit;
  @HiveField(2)
  String? corrosionLoop;
  @HiveField(3)
  String? materialOfConstruction;
  @HiveField(4)
  num? temperature;
  @HiveField(5)
  List<Map<String,dynamic>>? mech571Result;
  @HiveField(6)
  String? fileName;
   @HiveField(7)
  String? currentDate;

  Map<String, dynamic> toJson() => {
    "id": id,
    "typeOfProcessUnit": typeOfProcessUnit,
    "corrosionLoop": corrosionLoop,
    "materialOfConstruction": materialOfConstruction,
    "temperature": temperature,
    "mech571Result": mech571Result,
    "fileName": fileName,
    "currentDate": currentDate,
  };
}
