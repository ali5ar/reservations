import '../entities/reservation.dart';

abstract class ReservationsRepository {
  Future<List<Reservation>> getReservations();
}