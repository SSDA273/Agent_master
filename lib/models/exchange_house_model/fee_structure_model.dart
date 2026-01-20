import 'package:json_annotation/json_annotation.dart';



part 'fee_structure_model.g.dart';

@JsonSerializable(explicitToJson: true)
class FeeStructureModel {
  String? type;
  dynamic value;

  FeeStructureModel({
    this.type,
    this.value,
  });

  factory FeeStructureModel.fromJson(Map<String, dynamic> json) =>
      _$FeeStructureModelFromJson(json);

  Map<String, dynamic> toJson() => _$FeeStructureModelToJson(this);
}
