import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/reservations_local_datasource.dart';
import '../../data/repositories/reservations_repository_impl.dart';
import '../../domain/entities/reservation.dart';
import '../../domain/repositories/reservations_repository.dart';
import '../../domain/usecases/get_reservations.dart';
import '../../domain/usecases/filter_reservations.dart';

// ---------- Providers wiring (DI) ----------
final reservationsLocalDataSourceProvider =
    Provider<ReservationsLocalDataSource>((ref) {
  return ReservationsLocalDataSourceImpl();
});

final reservationsRepositoryProvider = Provider<ReservationsRepository>((ref) {
  final local = ref.watch(reservationsLocalDataSourceProvider);
  return ReservationsRepositoryImpl(local);
});

final getReservationsProvider = Provider<GetReservations>((ref) {
  final repo = ref.watch(reservationsRepositoryProvider);
  return GetReservations(repo);
});

final filterReservationsProvider = Provider<FilterReservations>((ref) {
  return const FilterReservations();
});

// ---------- Controller State ----------
class ReservationsState {
  final ReservationFilter filter;
  final AsyncValue<List<Reservation>> all;

  const ReservationsState({
    required this.filter,
    required this.all,
  });

  ReservationsState copyWith({
    ReservationFilter? filter,
    AsyncValue<List<Reservation>>? all,
  }) {
    return ReservationsState(
      filter: filter ?? this.filter,
      all: all ?? this.all,
    );
  }
}

// ---------- Notifier ----------
class ReservationsController extends Notifier<ReservationsState> {
  @override
  ReservationsState build() {
    // state ابتدائي
    state = const ReservationsState(
      filter: ReservationFilter.all,
      all: AsyncValue.loading(),
    );

    // ابدأ التحميل
    _load();
    return state;
  }

  Future<void> _load() async {
    final uc = ref.read(getReservationsProvider);
    try {
      final data = await uc();
      state = state.copyWith(all: AsyncValue.data(data));
    } catch (e, st) {
      state = state.copyWith(all: AsyncValue.error(e, st));
    }
  }

  void changeFilter(ReservationFilter f) {
    state = state.copyWith(filter: f);
  }

  Future<void> refresh() async => _load();
}

final reservationsControllerProvider =
    NotifierProvider<ReservationsController, ReservationsState>(
        ReservationsController.new);

// ---------- Derived provider: filtered list ----------
final filteredReservationsProvider = Provider<AsyncValue<List<Reservation>>>((ref) {
  final st = ref.watch(reservationsControllerProvider);
  final filterUc = ref.watch(filterReservationsProvider);

  return st.all.whenData((items) {
    return filterUc(items: items, filter: st.filter);
  });
});