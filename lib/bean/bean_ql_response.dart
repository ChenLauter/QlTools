import 'package:json_annotation/json_annotation.dart';

part 'bean_ql_response.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class QLApiResponse<T> {
  @JsonKey()
  final int code;
  final String? message;
  final T? data;

  QLApiResponse(
      {required this.code, required this.message, required this.data});

  factory QLApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$QLApiResponseFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(
    Object? Function(T value) toJsonT,
  ) =>
      _$QLApiResponseToJson(this, toJsonT);
}
