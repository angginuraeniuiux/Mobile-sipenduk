class DashboardModel {
  final int totaluser;
  final int totalruangan;
  final int totalBooking;
  final int ruanganTersedia;

  DashboardModel({
    required this.totaluser,
    required this.totalruangan,
    required this.totalBooking,
    required this.ruanganTersedia,
  });

  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      totaluser: json['totaluser'] ?? 0,
      totalruangan: json['totalruangan'] ?? 0,
      totalBooking: json['totalBooking'] ?? 0,
      ruanganTersedia: json['ruanganTersedia'] ?? 0,
    );
  }
}
