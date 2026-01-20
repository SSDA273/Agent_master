import 'package:json_annotation/json_annotation.dart';



part 'bill_info_model.g.dart';

@JsonSerializable()
class BillsInfoModel {
  @JsonKey(name: 'transaction_id') final String? transactionId;
  @JsonKey(name: 'debit_amount_currency') final String? debitCurrency;
  @JsonKey(name: 'createdAt') final DateTime? date;
  @JsonKey(name: 'debit_amount') final num? debitAmount;
  @JsonKey(name: 'total_fee') final num? totalFee;

  BillsInfoModel({
    this.transactionId,
    this.date,
    this.debitCurrency,
    this.debitAmount,
    this.totalFee,
  });

  factory BillsInfoModel.fromJson(Map<String, dynamic> json) =>
      _$BillsInfoModelFromJson(json);

  Map<String, dynamic> toJson() => _$BillsInfoModelToJson(this);
}
