// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fee_structure_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FeeStructureModel _$FeeStructureModelFromJson(Map<String, dynamic> json) =>
    FeeStructureModel(
      type: json['type'] as String?,
      value: json['value'],
    );

Map<String, dynamic> _$FeeStructureModelToJson(FeeStructureModel instance) =>
    <String, dynamic>{
      'type': instance.type,
      'value': instance.value,
    };
