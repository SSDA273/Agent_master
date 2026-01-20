import 'package:json_annotation/json_annotation.dart';
import 'package:unitey_agent/models/customer_transaction_model/customer_transaction_result.dart';

part 'customer_transaction_model.g.dart';

@JsonSerializable(explicitToJson: true)
class CustomerTransactionModel {
  final String message;
  final List<CustomerTransactionResult>? result;
  final int statusCode;

  CustomerTransactionModel({required this.statusCode,required this.message,required this.result});

  factory CustomerTransactionModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerTransactionModelFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerTransactionModelToJson(this);
}
