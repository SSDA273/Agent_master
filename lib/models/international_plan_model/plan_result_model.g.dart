// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan_result_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlanResultModel _$PlanResultModelFromJson(Map<String, dynamic> json) =>
    PlanResultModel(
      planValidity: json['plan_validity'] as String,
      amount: json['amount'] as String,
      planType: json['plan_type'] as String,
      circleId: json['circle_id'] as String,
      planDetailItem: json['plan_detail_item'] as String,
      operatorId: json['operator_id'] as String,
      planCode: json['plan_code'] as String,
      dataBenefit: json['data_benefit'] as String,
      planName: json['plan_name'] as String,
      planTabName: json['panTabName'] as String,
      special: json['special'] as String,
      operatorName: json['operator_name'] as String,
      isPopular: json['ispopular'] as String,
      talkTime: json['talktime'] as String,
      planId: json['plan_id'] as String,
      planDescription: json['plan_description'] as String,
    );

Map<String, dynamic> _$PlanResultModelToJson(PlanResultModel instance) =>
    <String, dynamic>{
      'plan_validity': instance.planValidity,
      'amount': instance.amount,
      'plan_type': instance.planType,
      'circle_id': instance.circleId,
      'plan_detail_item': instance.planDetailItem,
      'operator_id': instance.operatorId,
      'plan_code': instance.planCode,
      'data_benefit': instance.dataBenefit,
      'plan_name': instance.planName,
      'panTabName': instance.planTabName,
      'special': instance.special,
      'operator_name': instance.operatorName,
      'ispopular': instance.isPopular,
      'talktime': instance.talkTime,
      'plan_id': instance.planId,
      'plan_description': instance.planDescription,
    };
