import 'package:bookitnow/model/entity/seat_type.dart';

class ItemSeatSlotVM {
  final String seatId;
  bool isSelected;
  final bool isOff;
  final bool isBooked;
  final SEAT_TYPE seatType;

  ItemSeatSlotVM({
    required this.seatId,
    this.isSelected = false,
    this.isOff = false,
    this.isBooked = false,
    required this.seatType,
  });

  /// Create a deep copy of this seat VM
  ItemSeatSlotVM copy() {
    return ItemSeatSlotVM(
      seatId: seatId,
      isSelected: isSelected,
      isOff: isOff,
      isBooked: isBooked,
      seatType: seatType,
    );
  }
}
