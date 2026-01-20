// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'result_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResultModel _$ResultModelFromJson(Map<String, dynamic> json) => ResultModel(
      id: json['_id'] as String?,
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      username: json['username'] as String?,
      entities: (json['entities'] as List<dynamic>?)
          ?.map((e) => EntityIdModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      profileImage: json['profileImage'] as String?,
    );

Map<String, dynamic> _$ResultModelToJson(ResultModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'username': instance.username,
      'profileImage': instance.profileImage,
      'entities': instance.entities?.map((e) => e.toJson()).toList(),
    };
