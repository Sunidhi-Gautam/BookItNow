// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: constant_identifier_names

part of 'seat_type.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SeatType _$SeatTypeFromJson(Map<String, dynamic> json) => SeatType(
  json['name'] as String,
  const StringAsDoubleConverter().fromJson(json['price'] as Object),
  $enumDecode(_$SEAT_TYPEEnumMap, json['seat_type']),
  (json['seat_rows'] as List<dynamic>)
      .map((e) => SeatRow.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SeatTypeToJson(SeatType instance) => <String, dynamic>{
  'name': instance.name,
  'price': const StringAsDoubleConverter().toJson(instance.price),
  'seat_type': _$SEAT_TYPEEnumMap[instance.type]!,
  'seat_rows': instance.seatRows,
};

const _$SEAT_TYPEEnumMap = {
  SEAT_TYPE.KING: 'king',
  SEAT_TYPE.QUEEN: 'queen',
  SEAT_TYPE.JACK: 'jack',
};
