import 'package:json_annotation/json_annotation.dart';

import 'customer_name_model.dart';


part 'transaction_result_model.g.dart';

@JsonSerializable(explicitToJson: true)
class TransactionResultModel {
  @JsonKey(name: 'transaction_ref') final String? referenceId;
  @JsonKey(name: 'reference_type') final String? referenceType;
  @JsonKey(name: 'transaction_datetime') final DateTime? date;
  final double? amount;
  final bool? verify;
  @JsonKey(name: 'from') final CustomerNameModel? customerName;
  @JsonKey(name: 'customer') final CustomerNameModel? customer;

  TransactionResultModel({
    this.referenceId,
    this.customer,
    this.referenceType,
    this.date,
    this.amount,
    this.verify,
    this.customerName,
  });

  factory TransactionResultModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionResultModelFromJson(json);

  Map<String, dynamic> toJson() => _$TransactionResultModelToJson(this);
}
