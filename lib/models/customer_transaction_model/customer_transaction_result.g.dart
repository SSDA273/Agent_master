// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_transaction_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerTransactionResult _$CustomerTransactionResultFromJson(
        Map<String, dynamic> json) =>
    CustomerTransactionResult(
      transactionId: json['transaction_id'] as String?,
      customer: json['customer'] == null
          ? null
          : CustomerNameModel.fromJson(
              json['customer'] as Map<String, dynamic>),
      transactionType: json['transaction_type'] as String?,
      date: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      billsInfo: json['billpayments'] == null
          ? null
          : BillsInfoModel.fromJson(
              json['billpayments'] as Map<String, dynamic>),
      remittanceInfo: json['remittance'] == null
          ? null
          : RemittanceInfoModel.fromJson(
              json['remittance'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CustomerTransactionResultToJson(
        CustomerTransactionResult instance) =>
    <String, dynamic>{
      'transaction_id': instance.transactionId,
      'transaction_type': instance.transactionType,
      'createdAt': instance.date?.toIso8601String(),
      'billpayments': instance.billsInfo?.toJson(),
      'remittance': instance.remittanceInfo?.toJson(),
      'customer': instance.customer?.toJson(),
    };
