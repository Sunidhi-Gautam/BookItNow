// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'categoryy.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Categoryy _$CategoryyFromJson(Map<String, dynamic> json) => Categoryy(
  (json['id'] as num).toInt(),
  json['name'] as String,
  json['icon'] as String,
);

Map<String, dynamic> _$CategoryyToJson(Categoryy instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'icon': instance.icon,
};
