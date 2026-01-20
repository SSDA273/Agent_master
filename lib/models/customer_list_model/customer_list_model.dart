import 'package:json_annotation/json_annotation.dart';

import 'list_result_model.dart';

part 'customer_list_model.g.dart';

@JsonSerializable(explicitToJson: true)
class CustomerListModel {
  final String message;
  final List<ListResultModel>? result;
  final int statusCode;

  CustomerListModel({required this.statusCode,required this.message,required this.result});

  factory CustomerListModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerListModelFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerListModelToJson(this);
}
