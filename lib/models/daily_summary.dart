class DailySummary {
  final String date;
  final double totalHours;

  DailySummary({required this.date, required this.totalHours});

  factory DailySummary.fromJson(Map<String, dynamic> json) {
    return DailySummary(
      date: json['date'],
      totalHours: (json['totalHours'] as num).toDouble(),
    );
  }
}