import 'package:json_annotation/json_annotation.dart';
part 'bean_ql_app.g.dart';
@JsonSerializable()
class QLAppConfigBean {
  final String host;
  final String clientId;
  final String clientSecret;

  String? token;

  QLAppConfigBean({required this.host, required this.clientId, required this.clientSecret});

  factory QLAppConfigBean.fromJson(Map<String, dynamic> json) => _$QLAppConfigBeanFromJson(json);

  Map<String, dynamic> toJson() => _$QLAppConfigBeanToJson(this);

}
