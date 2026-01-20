import 'package:json_annotation/json_annotation.dart';
import 'package:unitey_agent/models/recent_transactions_model/transaction_result_model.dart';

part 'recent_transaction_model.g.dart';

@JsonSerializable(explicitToJson: true)
class RecentTransactionModel {
  final String message;
  final List<TransactionResultModel>? result;
  final int statusCode;

  RecentTransactionModel({required this.statusCode,required this.message,required this.result});

  factory RecentTransactionModel.fromJson(Map<String, dynamic> json) =>
      _$RecentTransactionModelFromJson(json);

  Map<String, dynamic> toJson() => _$RecentTransactionModelToJson(this);
}
