// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mech_screener_db_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MechScreenerDb _$MechScreenerDbFromJson(Map<String, dynamic> json) =>
    MechScreenerDb(
      typeOfUnit: json['TypeOfUnit'] as String,
      corrosionLoop: json['CorrosionLoop'] as String,
      hiddenDamageId: json['HiddenDamageID'],
      hiddenProbableDamageMechanisms:
          json['HiddenProbableDamageMechanisms'] as String?,
      materialofConstruction: json['MaterialofConstruction'] as String,
    );

Map<String, dynamic> _$MechScreenerDbToJson(MechScreenerDb instance) =>
    <String, dynamic>{
      'TypeOfUnit': instance.typeOfUnit,
      'CorrosionLoop': instance.corrosionLoop,
      'HiddenDamageID': instance.hiddenDamageId,
      'HiddenProbableDamageMechanisms': instance.hiddenProbableDamageMechanisms,
      'MaterialofConstruction': instance.materialofConstruction,
    };
