import 'package:json_annotation/json_annotation.dart';
import 'package:unitey_agent/models/entity_list_model/result_model.dart';

part 'entity_list_model.g.dart';

@JsonSerializable(explicitToJson: true)
class EntityListModel {
  final String message;
  final ResultModel? result;
  final int statusCode;

  EntityListModel({required this.message, this.result,required this.statusCode});

  factory EntityListModel.fromJson(Map<String, dynamic> json) =>
      _$EntityListModelFromJson(json);

  Map<String, dynamic> toJson() => _$EntityListModelToJson(this);
}
