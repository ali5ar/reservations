import '../entities/reservation.dart';

class FilterReservations {
  const FilterReservations();

  List<Reservation> call({
    required List<Reservation> items,
    required ReservationFilter filter,
  }) {
    switch (filter) {
      case ReservationFilter.all:
        return items;
      case ReservationFilter.taxi:
        return items.where((e) => e.type == ReservationType.taxi).toList();
      case ReservationFilter.delivery:
        return items.where((e) => e.type == ReservationType.delivery).toList();
    }
  }
}