// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'entity_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EntityListModel _$EntityListModelFromJson(Map<String, dynamic> json) =>
    EntityListModel(
      message: json['message'] as String,
      result: json['result'] == null
          ? null
          : ResultModel.fromJson(json['result'] as Map<String, dynamic>),
      statusCode: (json['statusCode'] as num).toInt(),
    );

Map<String, dynamic> _$EntityListModelToJson(EntityListModel instance) =>
    <String, dynamic>{
      'message': instance.message,
      'result': instance.result?.toJson(),
      'statusCode': instance.statusCode,
    };
