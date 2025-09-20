// ignore: slash_for_doc_comments
import 'viewmodel.dart';
import 'package:equatable/equatable.dart';

// ignore: slash_for_doc_comments
/**
    ItemGridSeatSlotVM
    --------ItemSeatRowVM
    ----------ItemSeatSlotVM
 */
class ItemGridSeatSlotVM extends Equatable {
  final int maxColumn;
  final String seatTypeName;

  final List<ItemSeatRowVM> seatRowVMs;

  const ItemGridSeatSlotVM({
    required this.maxColumn,
    required this.seatTypeName,
    required this.seatRowVMs,
  });

  @override
  List<Object> get props => [maxColumn, seatTypeName, seatRowVMs];
}
