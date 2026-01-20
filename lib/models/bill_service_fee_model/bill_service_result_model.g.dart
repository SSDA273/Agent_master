// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bill_service_result_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BillServiceResultModel _$BillServiceResultModelFromJson(
        Map<String, dynamic> json) =>
    BillServiceResultModel(
      totalFee: (json['total_fee'] as num?)?.toDouble(),
      amount: (json['amount'] as num?)?.toDouble(),
      customerFee: (json['customer_fee'] as num?)?.toDouble(),
      agentFee: (json['agent_fee'] as num?)?.toDouble(),
      totalAmount: (json['total_amount'] as num?)?.toDouble(),
      rechargeAmount: (json['recharge_amount'] as num?)?.toDouble(),
      rechargeCurrency: json['recharge_currency'] as String?,
      feeStructure: (json['fee_structure'] as List<dynamic>?)
          ?.map((e) => e as Map<String, dynamic>)
          .toList(),
    );

Map<String, dynamic> _$BillServiceResultModelToJson(
        BillServiceResultModel instance) =>
    <String, dynamic>{
      'total_fee': instance.totalFee,
      'customer_fee': instance.customerFee,
      'agent_fee': instance.agentFee,
      'amount': instance.amount,
      'total_amount': instance.totalAmount,
      'recharge_amount': instance.rechargeAmount,
      'recharge_currency': instance.rechargeCurrency,
      'fee_structure': instance.feeStructure,
    };
