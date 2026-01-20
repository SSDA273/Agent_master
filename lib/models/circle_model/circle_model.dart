import 'package:json_annotation/json_annotation.dart';

import 'circle_result_model.dart';


part 'circle_model.g.dart';

@JsonSerializable(explicitToJson: true)
class CircleModel {
  final String message;
  final  List<CircleResultModel>? result;
  final int statusCode;

  CircleModel({required this.message, this.result,required this.statusCode});

  factory CircleModel.fromJson(Map<String, dynamic> json) =>
      _$CircleModelFromJson(json);

  Map<String, dynamic> toJson() => _$CircleModelToJson(this);
}
