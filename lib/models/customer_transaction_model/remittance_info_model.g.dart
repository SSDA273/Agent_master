// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'remittance_info_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RemittanceInfoModel _$RemittanceInfoModelFromJson(Map<String, dynamic> json) =>
    RemittanceInfoModel(
      transactionId: json['transaction_id'] as String?,
      date: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      fromCurrency: json['from_currency'] as String?,
      toCurrency: json['to_currency'] as String?,
      amountReceived: json['amount_received'] as num?,
      amountSent: json['amount_sent'] as num?,
      totalFee: json['total_fee'] as num?,
    );

Map<String, dynamic> _$RemittanceInfoModelToJson(
        RemittanceInfoModel instance) =>
    <String, dynamic>{
      'transaction_id': instance.transactionId,
      'from_currency': instance.fromCurrency,
      'to_currency': instance.toCurrency,
      'createdAt': instance.date?.toIso8601String(),
      'amount_sent': instance.amountSent,
      'amount_received': instance.amountReceived,
      'total_fee': instance.totalFee,
    };
