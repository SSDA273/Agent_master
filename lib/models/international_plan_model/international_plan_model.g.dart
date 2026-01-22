// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'international_plan_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InternationalPlanModel _$InternationalPlanModelFromJson(
        Map<String, dynamic> json) =>
    InternationalPlanModel(
      statusCode: (json['statusCode'] as num).toInt(),
      message: json['message'] as String,
      result: (json['result'] as List<dynamic>?)
          ?.map((e) => PlanResultModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$InternationalPlanModelToJson(
        InternationalPlanModel instance) =>
    <String, dynamic>{
      'message': instance.message,
      'result': instance.result?.map((e) => e.toJson()).toList(),
      'statusCode': instance.statusCode,
    };
