import 'package:json_annotation/json_annotation.dart';
import 'package:unitey_agent/models/exchange_house_model/fee_structure_model.dart';



part 'fee_element_model.g.dart';

@JsonSerializable(explicitToJson: true)
class FeeElementModel {
  String? type;
  @JsonKey(name: "fee_structure") final List<FeeStructureModel>? feeStructure;

  FeeElementModel({
    this.type,
    this.feeStructure,
  });

  factory FeeElementModel.fromJson(Map<String, dynamic> json) =>
      _$FeeElementModelFromJson(json);

  Map<String, dynamic> toJson() => _$FeeElementModelToJson(this);
}
