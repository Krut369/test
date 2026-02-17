// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mech_571_db_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Mech571Db _$Mech571DbFromJson(Map<String, dynamic> json) => Mech571Db(
      api571PfdDamageId: json['api571pfdDamageId'] as String,
      api571DamageMechanism: json['api571DamageMechanism'] as String,
      minTemp: json['minTemp'] as num,
      maxTemp: json['maxTemp'] as num,
      description: json['description'] as String,
      carbonSteel: json['Carbon Steel'] as String?,
      ss300: json['300 SS'] as String?,
      ss400: json['400 SS'] as String?,
      incoloy800: json['Incoloy 800'] as String?,
      nickel: json['Nickel'] as String?,
      alloy20: json['Alloy 20'] as String?,
      halfMo: json['0.5 Mo'] as String?,
    );

Map<String, dynamic> _$Mech571DbToJson(Mech571Db instance) => <String, dynamic>{
      'api571pfdDamageId': instance.api571PfdDamageId,
      'api571DamageMechanism': instance.api571DamageMechanism,
      'minTemp': instance.minTemp,
      'maxTemp': instance.maxTemp,
      'description': instance.description,
      'Carbon Steel': instance.carbonSteel,
      '300 SS': instance.ss300,
      '400 SS': instance.ss400,
      'Incoloy 800': instance.incoloy800,
      'Nickel': instance.nickel,
      'Alloy 20': instance.alloy20,
      '0.5 Mo': instance.halfMo,
    };
