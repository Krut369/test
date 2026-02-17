import 'package:json_annotation/json_annotation.dart';

part 'mech_571_db_model.g.dart';

@JsonSerializable()
class Mech571Db {
  @JsonKey(name: 'api571pfdDamageId')
  final String api571PfdDamageId;
  final String api571DamageMechanism;
  final num minTemp;
  final num maxTemp;
  final String description;
  @JsonKey(name: 'Carbon Steel')
  final String? carbonSteel;
  @JsonKey(name: '300 SS')
  final String? ss300;
  @JsonKey(name: '400 SS')
  final String? ss400;
  @JsonKey(name: 'Incoloy 800')
  final String? incoloy800;
  @JsonKey(name: 'Nickel')
  final String? nickel;
  @JsonKey(name: 'Alloy 20')
  final String? alloy20;
  @JsonKey(name: '0.5 Mo')
  final String? halfMo;

  Mech571Db({
    required this.api571PfdDamageId,
    required this.api571DamageMechanism,
    required this.minTemp,
    required this.maxTemp,
    required this.description,
    this.carbonSteel,
    this.ss300,
    this.ss400,
    this.incoloy800,
    this.nickel,
    this.alloy20,
    this.halfMo,
  });

  factory Mech571Db.fromJson(Map<String, dynamic> json) => _$Mech571DbFromJson(json);
  Map<String, dynamic> toJson() => _$Mech571DbToJson(this);
}
