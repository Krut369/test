// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mesh_screener_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MechScreenerModel _$MechScreenerModelFromJson(Map<String, dynamic> json) =>
    MechScreenerModel(
      typeOfProcess: json['typeOfProcess'] as String,
      corrosionLoopData: (json['corrosionLoopData'] as List<dynamic>)
          .map((e) => CorrosionLoopDatum.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MechScreenerModelToJson(MechScreenerModel instance) =>
    <String, dynamic>{
      'typeOfProcess': instance.typeOfProcess,
      'corrosionLoopData': instance.corrosionLoopData,
    };

CorrosionLoopDatum _$CorrosionLoopDatumFromJson(Map<String, dynamic> json) =>
    CorrosionLoopDatum(
      corrosionLoop: json['corrosionLoop'] as String,
    );

Map<String, dynamic> _$CorrosionLoopDatumToJson(CorrosionLoopDatum instance) =>
    <String, dynamic>{
      'corrosionLoop': instance.corrosionLoop,
    };
