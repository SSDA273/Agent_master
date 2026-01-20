// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_result_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ListResultModel _$ListResultModelFromJson(Map<String, dynamic> json) =>
    ListResultModel(
      id: json['_id'] as String?,
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      middleName: json['middleName'] as String?,
      profileImage: json['profileImage'] as String?,
      mobileNumber: json['mobileNumber'] as String?,
      emiratesId: json['emiratesId'] as String?,
      isActive: json['isActive'] as bool?,
    );

Map<String, dynamic> _$ListResultModelToJson(ListResultModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'middleName': instance.middleName,
      'profileImage': instance.profileImage,
      'mobileNumber': instance.mobileNumber,
      'emiratesId': instance.emiratesId,
      'isActive': instance.isActive,
    };
