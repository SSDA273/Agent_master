// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerListModel _$CustomerListModelFromJson(Map<String, dynamic> json) =>
    CustomerListModel(
      statusCode: (json['statusCode'] as num).toInt(),
      message: json['message'] as String,
      result: (json['result'] as List<dynamic>?)
          ?.map((e) => ListResultModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CustomerListModelToJson(CustomerListModel instance) =>
    <String, dynamic>{
      'message': instance.message,
      'result': instance.result?.map((e) => e.toJson()).toList(),
      'statusCode': instance.statusCode,
    };
