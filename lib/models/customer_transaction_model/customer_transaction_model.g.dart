// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_transaction_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerTransactionModel _$CustomerTransactionModelFromJson(
        Map<String, dynamic> json) =>
    CustomerTransactionModel(
      statusCode: (json['statusCode'] as num).toInt(),
      message: json['message'] as String,
      result: (json['result'] as List<dynamic>?)
          ?.map((e) =>
              CustomerTransactionResult.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CustomerTransactionModelToJson(
        CustomerTransactionModel instance) =>
    <String, dynamic>{
      'message': instance.message,
      'result': instance.result?.map((e) => e.toJson()).toList(),
      'statusCode': instance.statusCode,
    };
