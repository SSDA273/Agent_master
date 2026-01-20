import 'package:json_annotation/json_annotation.dart';


part 'customer_name_model.g.dart';

@JsonSerializable()
class CustomerNameModel {
  @JsonKey(name: 'firstName') final String? firstName;
  @JsonKey(name: 'lastName') final String? lastName;

  CustomerNameModel({
    this.firstName,
    this.lastName,
  });

  factory CustomerNameModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerNameModelFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerNameModelToJson(this);
}
