import 'package:json_annotation/json_annotation.dart';
import 'entity_id_model.dart';

part 'result_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ResultModel {
  @JsonKey(name: "_id") final String? id;
  final String? firstName;
  final String? lastName;
  final String? username;
  final String? profileImage;
  final List<EntityIdModel>? entities;

  ResultModel({
    this.id,
    this.firstName,
    this.lastName,
    this.username,
    this.entities,
    this.profileImage,
});

  factory ResultModel.fromJson(Map<String, dynamic> json) =>
      _$ResultModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResultModelToJson(this);
}
