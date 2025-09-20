// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seat_row.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SeatRow _$SeatRowFromJson(Map<String, dynamic> json) => SeatRow(
  rowId: json['id'] as String,
  count: (json['count'] as num).toInt(),
  offs: (json['offs'] as List<dynamic>).map((e) => (e as num).toInt()).toList(),
  booked: (json['booked'] as List<dynamic>)
      .map((e) => (e as num).toInt())
      .toList(),
);

Map<String, dynamic> _$SeatRowToJson(SeatRow instance) => <String, dynamic>{
  'id': instance.rowId,
  'count': instance.count,
  'offs': instance.offs,
  'booked': instance.booked,
};
