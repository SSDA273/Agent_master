// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_result_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TransactionResultModel _$TransactionResultModelFromJson(
        Map<String, dynamic> json) =>
    TransactionResultModel(
      referenceId: json['transaction_ref'] as String?,
      customer: json['customer'] == null
          ? null
          : CustomerNameModel.fromJson(
              json['customer'] as Map<String, dynamic>),
      referenceType: json['reference_type'] as String?,
      date: json['transaction_datetime'] == null
          ? null
          : DateTime.parse(json['transaction_datetime'] as String),
      amount: (json['amount'] as num?)?.toDouble(),
      verify: json['verify'] as bool?,
      customerName: json['from'] == null
          ? null
          : CustomerNameModel.fromJson(json['from'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TransactionResultModelToJson(
        TransactionResultModel instance) =>
    <String, dynamic>{
      'transaction_ref': instance.referenceId,
      'reference_type': instance.referenceType,
      'transaction_datetime': instance.date?.toIso8601String(),
      'amount': instance.amount,
      'verify': instance.verify,
      'from': instance.customerName?.toJson(),
      'customer': instance.customer?.toJson(),
    };
