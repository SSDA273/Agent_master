// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_entity_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ListEntityModel _$ListEntityModelFromJson(Map<String, dynamic> json) =>
    ListEntityModel(
      id: json['_id'] as String?,
      name: json['name'] as String?,
      logo: json['logo'] as String?,
      entityKey: json['entity_key'] as String?,
    );

Map<String, dynamic> _$ListEntityModelToJson(ListEntityModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'name': instance.name,
      'logo': instance.logo,
      'entity_key': instance.entityKey,
    };
