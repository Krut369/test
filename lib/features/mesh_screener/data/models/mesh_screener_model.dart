import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/base_model.dart';

part 'mesh_screener_model.g.dart';

@JsonSerializable()
class MechScreenerModel implements ProcessModel {
  final String typeOfProcess;
  final List<CorrosionLoopDatum> corrosionLoopData;

  MechScreenerModel({
    required this.typeOfProcess,
    required this.corrosionLoopData,
  });

  factory MechScreenerModel.fromJson(Map<String, dynamic> json) => _$MechScreenerModelFromJson(json);
  
  @override
  Map<String, dynamic> toJson() => _$MechScreenerModelToJson(this);
  
  @override
  String get processType => typeOfProcess;
  
  @override
  String get displayLabel => typeOfProcess;
  
  @override
  String get identifier => typeOfProcess;
}

@JsonSerializable()
class CorrosionLoopDatum implements CorrosionLoopModel {
  final String corrosionLoop;

  CorrosionLoopDatum({
    required this.corrosionLoop,
  });

  factory CorrosionLoopDatum.fromJson(Map<String, dynamic> json) => _$CorrosionLoopDatumFromJson(json);
  
  @override
  Map<String, dynamic> toJson() => _$CorrosionLoopDatumToJson(this);
  
  @override
  String get loopIdentifier => corrosionLoop;
  
  @override
  String get displayLabel => corrosionLoop;
  
  @override
  String get identifier => corrosionLoop;
}
