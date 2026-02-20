import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_app/features/presentation/controllers/reservations_riverpod.dart';


import '../widgets/reservation_card.dart';
import '../widgets/reservations_tabs.dart';

class ReservationsPage extends ConsumerWidget {
  const ReservationsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(reservationsControllerProvider);
    final filtered = ref.watch(filteredReservationsProvider);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            ReservationsTabs(
              current: state.filter,
              onChanged: (f) =>
                  ref.read(reservationsControllerProvider.notifier).changeFilter(f),
            ),

            Expanded(
              child: filtered.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text("صار خطأ أثناء تحميل الحجوزات"),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: () => ref
                            .read(reservationsControllerProvider.notifier)
                            .refresh(),
                        child: const Text("إعادة المحاولة"),
                      ),
                    ],
                  ),
                ),
                data: (items) => ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: items.length,
                  itemBuilder: (_, i) => InkWell(
                    onTap: () {},
                    child: ReservationCard(item: items[i]),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}