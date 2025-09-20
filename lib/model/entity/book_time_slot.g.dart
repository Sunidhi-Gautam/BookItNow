// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book_time_slot.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BookTimeSlot _$BookTimeSlotFromJson(Map<String, dynamic> json) => BookTimeSlot(
  cine: Cine.fromJson(json['cine'] as Map<String, dynamic>),
  timeSlots: (json['timeSlots'] as List<dynamic>)
      .map((e) => TimeSlot.fromJson(e as Map<String, dynamic>))
      .toList(),
  tami: (json['tami'] as List<dynamic>).map((e) => e as String).toList(),
);

Map<String, dynamic> _$BookTimeSlotToJson(BookTimeSlot instance) =>
    <String, dynamic>{
      'cine': instance.cine,
      'timeSlots': instance.timeSlots,
      'tami': instance.tami,
    };
