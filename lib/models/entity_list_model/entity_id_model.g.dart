// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'entity_id_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EntityIdModel _$EntityIdModelFromJson(Map<String, dynamic> json) =>
    EntityIdModel(
      id: json['id'] == null
          ? null
          : ListEntityModel.fromJson(json['id'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$EntityIdModelToJson(EntityIdModel instance) =>
    <String, dynamic>{
      'id': instance.id?.toJson(),
    };
