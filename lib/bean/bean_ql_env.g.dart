// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bean_ql_env.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QLEnvBean _$QLEnvBeanFromJson(Map<String, dynamic> json) => QLEnvBean(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      value: json['value'] as String,
      status: (json['status'] as num).toInt(),
      remarks: json['remarks'] as String?,
    );

Map<String, dynamic> _$QLEnvBeanToJson(QLEnvBean instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'value': instance.value,
      'status': instance.status,
      'remarks': instance.remarks,
    };
