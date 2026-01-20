import 'package:json_annotation/json_annotation.dart';

import 'list_entity_model.dart';

part 'entity_id_model.g.dart';

@JsonSerializable(explicitToJson: true)
class EntityIdModel {
   final ListEntityModel? id;

   EntityIdModel({
    this.id,
  });

  factory EntityIdModel.fromJson(Map<String, dynamic> json) =>
      _$EntityIdModelFromJson(json);

  Map<String, dynamic> toJson() => _$EntityIdModelToJson(this);
}
