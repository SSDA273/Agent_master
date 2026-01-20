// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fee_element_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FeeElementModel _$FeeElementModelFromJson(Map<String, dynamic> json) =>
    FeeElementModel(
      type: json['type'] as String?,
      feeStructure: (json['fee_structure'] as List<dynamic>?)
          ?.map((e) => FeeStructureModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FeeElementModelToJson(FeeElementModel instance) =>
    <String, dynamic>{
      'type': instance.type,
      'fee_structure': instance.feeStructure?.map((e) => e.toJson()).toList(),
    };
