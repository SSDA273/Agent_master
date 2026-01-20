// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bill_info_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BillsInfoModel _$BillsInfoModelFromJson(Map<String, dynamic> json) =>
    BillsInfoModel(
      transactionId: json['transaction_id'] as String?,
      date: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      debitCurrency: json['debit_amount_currency'] as String?,
      debitAmount: json['debit_amount'] as num?,
      totalFee: json['total_fee'] as num?,
    );

Map<String, dynamic> _$BillsInfoModelToJson(BillsInfoModel instance) =>
    <String, dynamic>{
      'transaction_id': instance.transactionId,
      'debit_amount_currency': instance.debitCurrency,
      'createdAt': instance.date?.toIso8601String(),
      'debit_amount': instance.debitAmount,
      'total_fee': instance.totalFee,
    };
