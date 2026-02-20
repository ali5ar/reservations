import '../models/reservation_model.dart';

abstract class ReservationsLocalDataSource {
  Future<List<ReservationModel>> fetchReservations();
}

class ReservationsLocalDataSourceImpl implements ReservationsLocalDataSource {
  @override
  Future<List<ReservationModel>> fetchReservations() async {
    // Mock data (بدل API حاليا)
    return const [
      ReservationModel(
        type: "تكسي",
        title: "تاكسي . مجدول",
        time: "16  فبراير 2025 - 2:55 ص",
        clock: "2:55 مساءً",
        from: "حي الامير",
        to: "أبو صخير",
        price: "5000 د.ع",
      ),
      ReservationModel(
        type: "توصيل",
        title: "توصيل",
        time: "16 فبراير 2025 - 8:00 م",
        clock: "12:00 صباحاً",
        from: "المطار",
        to: "المكرمة",
        price: "5000 د.ع",
      ),
      ReservationModel(
        type: "تكسي",
        title: "تكسي . نشط",
        time: "16 فبراير 2025 - 8:00 م",
        clock: "8:00 مساءً",
        from: "الكوفة",
        to: "المهندسين",
        price: "5000 د.ع",
      ),
    ];
  }
}