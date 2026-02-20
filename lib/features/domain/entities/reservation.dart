enum ReservationType { taxi, delivery }
enum ReservationFilter { all, taxi, delivery }

class Reservation {
  final ReservationType type;
  final String title;
  final String timeText;
  final String clockText;
  final String from;
  final String to;
  final String priceText;

  const Reservation({
    required this.type,
    required this.title,
    required this.timeText,
    required this.clockText,
    required this.from,
    required this.to,
    required this.priceText,
  });
}