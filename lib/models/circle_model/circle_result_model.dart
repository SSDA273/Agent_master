import 'package:json_annotation/json_annotation.dart';

part 'circle_result_model.g.dart';

@JsonSerializable()
class CircleResultModel {
  final String name;
  final String code;

  CircleResultModel({
   required this.name,
    required this.code,});

  factory CircleResultModel.fromJson(Map<String, dynamic> json) =>
      _$CircleResultModelFromJson(json);

  Map<String, dynamic> toJson() => _$CircleResultModelToJson(this);
}
