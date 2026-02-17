// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mesh_screener_result_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MechScreenerResultModelAdapter
    extends TypeAdapter<MechScreenerResultModel> {
  @override
  final int typeId = 9;

  @override
  MechScreenerResultModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MechScreenerResultModel()
      ..id = fields[0] as String?
      ..typeOfProcessUnit = fields[1] as String?
      ..corrosionLoop = fields[2] as String?
      ..materialOfConstruction = fields[3] as String?
      ..temperature = fields[4] as num?
      ..mech571Result = (fields[5] as List?)
          ?.map((dynamic e) => (e as Map).cast<String, dynamic>())
          ?.toList()
      ..fileName = fields[6] as String?
      ..currentDate = fields[7] as String?;
  }

  @override
  void write(BinaryWriter writer, MechScreenerResultModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.typeOfProcessUnit)
      ..writeByte(2)
      ..write(obj.corrosionLoop)
      ..writeByte(3)
      ..write(obj.materialOfConstruction)
      ..writeByte(4)
      ..write(obj.temperature)
      ..writeByte(5)
      ..write(obj.mech571Result)
      ..writeByte(6)
      ..write(obj.fileName)
      ..writeByte(7)
      ..write(obj.currentDate);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MechScreenerResultModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
