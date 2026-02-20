import 'package:flutter/material.dart';
import '../../domain/entities/reservation.dart';

extension ReservationTypeUi on ReservationType {
  Color get color => this == ReservationType.taxi ? Colors.amber : Colors.blue;
  IconData get icon =>
      this == ReservationType.taxi ? Icons.local_taxi : Icons.delivery_dining;
}

class ReservationCard extends StatelessWidget {
  final Reservation item;
  const ReservationCard({super.key, required this.item});

  static const _titleStyle = TextStyle(fontSize: 18, fontWeight: FontWeight.bold);
  static const _placeStyle = TextStyle(fontSize: 20, fontWeight: FontWeight.bold);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10.0),
                decoration: BoxDecoration(
                  color: item.type.color,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(item.type.icon, color: Colors.white),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Text(
                  "${item.title}\n${item.timeText}",
                  style: _titleStyle,
                  textAlign: TextAlign.start,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _PlaceRow(icon: Icons.circle_outlined, text: item.from),
          const SizedBox(height: 22),
          _PlaceRow(icon: Icons.circle, text: item.to),
          const SizedBox(height: 22),
          Container(color: Colors.black, height: 0.08),
          const SizedBox(height: 7),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                item.clockText,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              Text(
                item.priceText,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PlaceRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _PlaceRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 10, color: Colors.black),
        const SizedBox(width: 7),
        Text(text, style: ReservationCard._placeStyle),
      ],
    );
  }
}