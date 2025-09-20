// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_time_slot_by_cine_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BookingTimeSlotByCineResponse _$BookingTimeSlotByCineResponseFromJson(
  Map<String, dynamic> json,
) => BookingTimeSlotByCineResponse(
  id: json['id'] as String,
  cine: Cine.fromJson(json['cine'] as Map<String, dynamic>),
  tami: (json['tami'] as List<dynamic>).map((e) => e as String).toList(),
  timeSlots: (json['time_slots'] as List<dynamic>)
      .map((e) => TimeSlot.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$BookingTimeSlotByCineResponseToJson(
  BookingTimeSlotByCineResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'cine': instance.cine,
  'tami': instance.tami,
  'time_slots': instance.timeSlots,
};
