import 'package:json_annotation/json_annotation.dart';

part 'mesh_screener_model.g.dart';

@JsonSerializable()
class MechScreenerModel {
  final String typeOfProcess;
  final List<CorrosionLoopDatum> corrosionLoopData;

  MechScreenerModel({
    required this.typeOfProcess,
    required this.corrosionLoopData,
  });

  factory MechScreenerModel.fromJson(Map<String, dynamic> json) => _$MechScreenerModelFromJson(json);
  Map<String, dynamic> toJson() => _$MechScreenerModelToJson(this);
}

@JsonSerializable()
class CorrosionLoopDatum {
  final String corrosionLoop;

  CorrosionLoopDatum({
    required this.corrosionLoop,
  });

  factory CorrosionLoopDatum.fromJson(Map<String, dynamic> json) => _$CorrosionLoopDatumFromJson(json);
  Map<String, dynamic> toJson() => _$CorrosionLoopDatumToJson(this);
}
