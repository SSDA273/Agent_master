import 'package:json_annotation/json_annotation.dart';



part 'remittance_info_model.g.dart';

@JsonSerializable()
class RemittanceInfoModel {
  @JsonKey(name: 'transaction_id') final String? transactionId;
  @JsonKey(name: 'from_currency') final String? fromCurrency;
  @JsonKey(name: 'to_currency') final String? toCurrency;
  @JsonKey(name: 'createdAt') final DateTime? date;
  @JsonKey(name: 'amount_sent') final num? amountSent;
  @JsonKey(name: 'amount_received') final num? amountReceived;
  @JsonKey(name: 'total_fee') final num? totalFee;

  RemittanceInfoModel({
    this.transactionId,
    this.date,
    this.fromCurrency,
    this.toCurrency,
    this.amountReceived,
    this.amountSent,
    this.totalFee,
  });

  factory RemittanceInfoModel.fromJson(Map<String, dynamic> json) =>
      _$RemittanceInfoModelFromJson(json);

  Map<String, dynamic> toJson() => _$RemittanceInfoModelToJson(this);
}
