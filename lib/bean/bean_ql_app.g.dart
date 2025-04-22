// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bean_ql_app.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QLAppConfigBean _$QLAppConfigBeanFromJson(Map<String, dynamic> json) =>
    QLAppConfigBean(
      host: json['host'] as String,
      clientId: json['clientId'] as String,
      clientSecret: json['clientSecret'] as String,
    )..token = json['token'] as String?;

Map<String, dynamic> _$QLAppConfigBeanToJson(QLAppConfigBean instance) =>
    <String, dynamic>{
      'host': instance.host,
      'clientId': instance.clientId,
      'clientSecret': instance.clientSecret,
      'token': instance.token,
    };
