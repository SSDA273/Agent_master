import 'package:json_annotation/json_annotation.dart';
import 'package:unitey_agent/models/international_plan_model/plan_result_model.dart';

part 'international_plan_model.g.dart';

@JsonSerializable(explicitToJson: true)
class InternationalPlanModel {
  final String message;
  final List<PlanResultModel>? result;
  final int statusCode;

  InternationalPlanModel({
    required this.statusCode,
    required this.message,
    required this.result,
  });

  factory InternationalPlanModel.fromJson(Map<String, dynamic> json) =>
      _$InternationalPlanModelFromJson(json);

  Map<String, dynamic> toJson() => _$InternationalPlanModelToJson(this);
}
