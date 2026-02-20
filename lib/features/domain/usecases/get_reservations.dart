import '../entities/reservation.dart';
import '../repositories/reservations_repository.dart';

class GetReservations {
  final ReservationsRepository repo;
  const GetReservations(this.repo);

  Future<List<Reservation>> call() => repo.getReservations();
}