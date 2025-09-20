// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_seat_slot_by_seat_type_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ListSeatSlotBySeatTypeResponse _$ListSeatSlotBySeatTypeResponseFromJson(
  Map<String, dynamic> json,
) => ListSeatSlotBySeatTypeResponse(
  (json['data'] as List<dynamic>)
      .map((e) => SeatType.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ListSeatSlotBySeatTypeResponseToJson(
  ListSeatSlotBySeatTypeResponse instance,
) => <String, dynamic>{'data': instance.data};
