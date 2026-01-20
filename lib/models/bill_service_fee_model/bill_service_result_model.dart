import 'package:json_annotation/json_annotation.dart';



part 'bill_service_result_model.g.dart';

@JsonSerializable(explicitToJson: true)
class BillServiceResultModel {
  @JsonKey(name: "total_fee") final double? totalFee;
  @JsonKey(name: "customer_fee") final double? customerFee;
  @JsonKey(name: "agent_fee") final double? agentFee;
  final double? amount;
  @JsonKey(name: "total_amount") final double? totalAmount;
  @JsonKey(name: "recharge_amount") final double? rechargeAmount;
  @JsonKey(name: "recharge_currency") final String? rechargeCurrency;
  @JsonKey(name: "fee_structure") final List<Map<String, dynamic>>? feeStructure;

  BillServiceResultModel({
    this.totalFee,
    this.amount,
    this.customerFee,
    this.agentFee,
    this.totalAmount,
    this.rechargeAmount,
    this.rechargeCurrency,
    this.feeStructure,});

  factory BillServiceResultModel.fromJson(Map<String, dynamic> json) =>
      _$BillServiceResultModelFromJson(json);

  Map<String, dynamic> toJson() => _$BillServiceResultModelToJson(this);
}
