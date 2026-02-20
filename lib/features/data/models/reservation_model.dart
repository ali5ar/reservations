import '../../domain/entities/reservation.dart';

class ReservationModel {
  final String type; // "تكسي" / "توصيل" (من مصدر الداتا)
  final String title;
  final String time;
  final String clock;
  final String from;
  final String to;
  final String price;

  const ReservationModel({
    required this.type,
    required this.title,
    required this.time,
    required this.clock,
    required this.from,
    required this.to,
    required this.price,
  });

  Reservation toEntity() {
    return Reservation(
      type: type == "تكسي" ? ReservationType.taxi : ReservationType.delivery,
      title: title,
      timeText: time,
      clockText: clock,
      from: from,
      to: to,
      priceText: price,
    );
  }
}