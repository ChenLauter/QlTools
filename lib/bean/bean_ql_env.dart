import 'package:json_annotation/json_annotation.dart';
part 'bean_ql_env.g.dart';

@JsonSerializable()
class QLEnvBean {

  static const int statusEnable = 0;
  static const int statusDisable = 1;

  final int id;
  final String name;
  final String value;
  final int status;
  final String? remarks;

  QLEnvBean({required this.id, required this.name, required this.value, required this.status, required this.remarks});

  factory QLEnvBean.fromJson(Map<String, dynamic> json) => _$QLEnvBeanFromJson(json);

  Map<String, dynamic> toJson() => _$QLEnvBeanToJson(this);
}
