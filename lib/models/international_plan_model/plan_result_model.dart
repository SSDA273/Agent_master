import 'package:json_annotation/json_annotation.dart';

part 'plan_result_model.g.dart';

@JsonSerializable()
class PlanResultModel {
  @JsonKey(name: "plan_validity")
  final String planValidity;
  final String amount;
  @JsonKey(name: "plan_type")
  final String planType;
  @JsonKey(name: "circle_id")
  final String circleId;
  @JsonKey(name: "plan_detail_item")
  final String planDetailItem;
  @JsonKey(name: "operator_id")
  final String operatorId;
  @JsonKey(name: "plan_code")
  final String planCode;
  @JsonKey(name: "data_benefit")
  final String dataBenefit;
  @JsonKey(name: "plan_name")
  final String planName;
  @JsonKey(name: "panTabName")
  final String planTabName;
  final String special;
  @JsonKey(name: "operator_name")
  final String operatorName;
  @JsonKey(name: "ispopular")
  final String isPopular;
  @JsonKey(name: "talktime")
  final String talkTime;
  @JsonKey(name: "plan_id")
  final String planId;
  @JsonKey(name: "plan_description")
  final String planDescription;

  PlanResultModel({
    required this.planValidity,
    required this.amount,
    required this.planType,
    required this.circleId,
    required this.planDetailItem,
    required this.operatorId,
    required this.planCode,
    required this.dataBenefit,
    required this.planName,
    required this.planTabName,
    required this.special,
    required this.operatorName,
    required this.isPopular,
    required this.talkTime,
    required this.planId,
    required this.planDescription,
  });

  factory PlanResultModel.fromJson(Map<String, dynamic> json) =>
      _$PlanResultModelFromJson(json);

  Map<String, dynamic> toJson() => _$PlanResultModelToJson(this);
}
