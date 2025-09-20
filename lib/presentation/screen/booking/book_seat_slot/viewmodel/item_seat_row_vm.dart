import 'package:equatable/equatable.dart';

import 'viewmodel.dart';

class ItemSeatRowVM extends Equatable {
  final String itemRowName;

  final List<ItemSeatSlotVM> seatSlotVMs;

  const ItemSeatRowVM({
    required this.itemRowName,
    required this.seatSlotVMs,
  });

  @override
  List<Object> get props => [itemRowName, seatSlotVMs];
}
