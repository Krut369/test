import 'package:json_annotation/json_annotation.dart';

part 'material_list_model.g.dart';

@JsonSerializable()
class MaterialListModel {
  final String materialName;

  MaterialListModel({required this.materialName});

  factory MaterialListModel.fromJson(Map<String, dynamic> json) => _$MaterialListModelFromJson(json);
  Map<String, dynamic> toJson() => _$MaterialListModelToJson(this);
}
