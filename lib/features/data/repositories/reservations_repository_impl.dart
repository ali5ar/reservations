import '../../domain/entities/reservation.dart';
import '../../domain/repositories/reservations_repository.dart';
import '../datasources/reservations_local_datasource.dart';

class ReservationsRepositoryImpl implements ReservationsRepository {
  final ReservationsLocalDataSource local;
  const ReservationsRepositoryImpl(this.local);

  @override
  Future<List<Reservation>> getReservations() async {
    final models = await local.fetchReservations();
    return models.map((m) => m.toEntity()).toList();
  }
}