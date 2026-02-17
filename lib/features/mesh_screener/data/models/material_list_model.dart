import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/base_model.dart';

part 'material_list_model.g.dart';

@JsonSerializable()
class MaterialListModel implements MaterialModel {
  @override
  final String materialName;

  MaterialListModel({required this.materialName});

  factory MaterialListModel.fromJson(Map<String, dynamic> json) => _$MaterialListModelFromJson(json);
  
  @override
  Map<String, dynamic> toJson() => _$MaterialListModelToJson(this);
  
  @override
  String get displayLabel => materialName;
  
  @override
  String get identifier => materialName;
}
