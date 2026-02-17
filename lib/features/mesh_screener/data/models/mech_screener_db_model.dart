import 'package:json_annotation/json_annotation.dart';

part 'mech_screener_db_model.g.dart';

@JsonSerializable()
class MechScreenerDb {
  @JsonKey(name: 'TypeOfUnit')
  final String typeOfUnit;
  @JsonKey(name: 'CorrosionLoop')
  final String corrosionLoop;
  @JsonKey(name: 'HiddenDamageID')
  final dynamic hiddenDamageId;
  @JsonKey(name: 'HiddenProbableDamageMechanisms')
  final String? hiddenProbableDamageMechanisms;
  @JsonKey(name: 'MaterialofConstruction')
  final String materialofConstruction;

  MechScreenerDb({
    required this.typeOfUnit,
    required this.corrosionLoop,
    required this.hiddenDamageId,
    this.hiddenProbableDamageMechanisms,
    required this.materialofConstruction,
  });

  factory MechScreenerDb.fromJson(Map<String, dynamic> json) => _$MechScreenerDbFromJson(json);
  Map<String, dynamic> toJson() => _$MechScreenerDbToJson(this);
}
