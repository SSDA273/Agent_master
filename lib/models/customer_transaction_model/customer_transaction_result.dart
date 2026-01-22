import 'package:json_annotation/json_annotation.dart';
import 'package:unitey_agent/models/customer_transaction_model/remittance_info_model.dart';

import 'bill_info_model.dart';
import 'customer_name_model.dart';


part 'customer_transaction_result.g.dart';

@JsonSerializable(explicitToJson: true)
class CustomerTransactionResult {
  @JsonKey(name: 'transaction_id') final String? transactionId;
  @JsonKey(name: 'transaction_type') final String? transactionType;
  @JsonKey(name: 'createdAt') final DateTime? date;
  @JsonKey(name: 'billpayments') final BillsInfoModel? billsInfo;
  @JsonKey(name: 'remittance') final RemittanceInfoModel? remittanceInfo;
  // @JsonKey(name: 'billsInfo') final BillsInfoModel? billsInfo;
  // @JsonKey(name: 'remittanceInfo') final RemittanceInfoModel? remittanceInfo;   //used for checking by shamanth.
  @JsonKey(name: 'customer') final CustomerNameModel? customer;

  CustomerTransactionResult({
    this.transactionId,
    this.customer,
    this.transactionType,
    this.date,
    this.billsInfo,
    this.remittanceInfo,
  });

  factory CustomerTransactionResult.fromJson(Map<String, dynamic> json) =>
      _$CustomerTransactionResultFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerTransactionResultToJson(this);
}
