import 'package:json_annotation/json_annotation.dart';

part 'list_result_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ListResultModel {
  @JsonKey(name: '_id')
  final String? id;
  final String? firstName;
  final String? lastName;
  final String? middleName;
  final String? profileImage;
  final String? mobileNumber;
  final String? emiratesId;
  final bool? isActive;

  ListResultModel({
    this.id,
    this.firstName,
    this.lastName,
    this.middleName,
    this.profileImage,
    this.mobileNumber,
    this.emiratesId,
    this.isActive,
  });

  factory ListResultModel.fromJson(Map<String, dynamic> json) =>
      _$ListResultModelFromJson(json);

  Map<String, dynamic> toJson() => _$ListResultModelToJson(this);
}
