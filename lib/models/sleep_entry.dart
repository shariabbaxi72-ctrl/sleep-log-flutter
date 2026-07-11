class SleepEntry {
  final String id;
  final DateTime sleepTime;
  final DateTime wakeTime;
  final double totalHours;
  final String date;

  SleepEntry({
    required this.id,
    required this.sleepTime,
    required this.wakeTime,
    required this.totalHours,
    required this.date,
  });

  factory SleepEntry.fromJson(Map<String, dynamic> json) {
    return SleepEntry(
      id: json['_id'],
      sleepTime: DateTime.parse(json['sleepTime']).toLocal(), // ✅ fix
      wakeTime: DateTime.parse(json['wakeTime']).toLocal(),   // ✅ fix
      totalHours: (json['totalHours'] as num).toDouble(),
      date: json['date'],
    );
  }
}