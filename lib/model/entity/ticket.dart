import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';

part 'ticket.g.dart';

@JsonSerializable()
class Ticket extends Equatable {
  final int id;

  @JsonKey(name: "show_name")
  final String showName;

  @JsonKey(name: "show_banner")
  final String showBanner;

  @JsonKey(name: "show_time_slot")
  final String showTimeSlot;

  @JsonKey(name: "book_time")
  final int bookTime;

  @JsonKey(name: "cine_name")
  final String cineName;

  final String seat;

  const Ticket(
    this.id,
    this.showName,
    this.showBanner,
    this.showTimeSlot,
    this.bookTime,
    this.cineName,
    this.seat,
  );

  factory Ticket.fromJson(Map<String, dynamic> json) => _$TicketFromJson(json);

  Map<String, dynamic> toJson() => _$TicketToJson(this);

  @override
  List<Object> get props => [id];

  @override
  String toString() {
    return 'Ticket{id: $id, showName: $showName, seat: $seat}';
  }
}
