import 'package:flutter/material.dart';
import '../../domain/entities/reservation.dart';

extension ReservationFilterUi on ReservationFilter {
  String get label {
    switch (this) {
      case ReservationFilter.all:
        return "الكل";
      case ReservationFilter.taxi:
        return "تكسي";
      case ReservationFilter.delivery:
        return "توصيل";
    }
  }

  IconData get icon {
    switch (this) {
      case ReservationFilter.all:
        return Icons.list;
      case ReservationFilter.taxi:
        return Icons.local_taxi;
      case ReservationFilter.delivery:
        return Icons.delivery_dining;
    }
  }
}

class ReservationsTabs extends StatelessWidget {
  final ReservationFilter current;
  final ValueChanged<ReservationFilter> onChanged;

  const ReservationsTabs({
    super.key,
    required this.current,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final tabs = const [
      ReservationFilter.all,
      ReservationFilter.taxi,
      ReservationFilter.delivery,
    ];

    return TabBar(
      isScrollable: true,
      onTap: (index) => onChanged(tabs[index]),
      unselectedLabelColor: Colors.black,
      labelColor: Colors.blue,
      indicatorColor: Colors.blue,
      tabs: tabs
          .map(
            (f) => Tab(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(f.icon, size: 16),
                  const SizedBox(width: 5),
                  Text(
                    f.label,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}