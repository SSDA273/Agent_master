// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recent_transaction_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecentTransactionModel _$RecentTransactionModelFromJson(
        Map<String, dynamic> json) =>
    RecentTransactionModel(
      statusCode: (json['statusCode'] as num).toInt(),
      message: json['message'] as String,
      result: (json['result'] as List<dynamic>?)
          ?.map(
              (e) => TransactionResultModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RecentTransactionModelToJson(
        RecentTransactionModel instance) =>
    <String, dynamic>{
      'message': instance.message,
      'result': instance.result?.map((e) => e.toJson()).toList(),
      'statusCode': instance.statusCode,
    };
