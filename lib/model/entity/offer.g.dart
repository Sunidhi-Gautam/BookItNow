// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: constant_identifier_names

part of 'offer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Offer _$OfferFromJson(Map<String, dynamic> json) => Offer(
  (json['id'] as num).toInt(),
  $enumDecode(_$OFFER_TYPEEnumMap, json['type']),
  json['title'] as String,
  json['content'] as String,
);

Map<String, dynamic> _$OfferToJson(Offer instance) => <String, dynamic>{
  'id': instance.id,
  'type': _$OFFER_TYPEEnumMap[instance.type]!,
  'title': instance.title,
  'content': instance.content,
};

const _$OFFER_TYPEEnumMap = {OFFER_TYPE.RED: 'red', OFFER_TYPE.GREEN: 'green'};
