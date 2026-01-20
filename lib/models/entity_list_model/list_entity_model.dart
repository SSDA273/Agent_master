import 'package:json_annotation/json_annotation.dart';

part 'list_entity_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ListEntityModel {
  @JsonKey(name: "_id") final String? id;
  final String? name;
  final String? logo;
  @JsonKey(name: "entity_key") final String? entityKey;

  ListEntityModel({
    this.id,
    this.name,
    this.logo,
    this.entityKey,
  });

  factory ListEntityModel.fromJson(Map<String, dynamic> json) =>
      _$ListEntityModelFromJson(json);

  Map<String, dynamic> toJson() => _$ListEntityModelToJson(this);
}
