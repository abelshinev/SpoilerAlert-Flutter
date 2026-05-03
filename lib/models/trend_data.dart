class TrendPoint {
  final String day;
  final int value;

  TrendPoint({
    required this.day,
    required this.value,
  });

  factory TrendPoint.fromJson(Map<String, dynamic> json) {
    return TrendPoint(
      day: json['day'],
      value: json['value'],
    );
  }
}

class TrendData {
  final List<TrendPoint> points;

  TrendData({required this.points});

  factory TrendData.fromJson(Map<String, dynamic> json) {
    var list = json['points'] as List;
    List<TrendPoint> points =
    list.map((e) => TrendPoint.fromJson(e)).toList();

    return TrendData(points: points);
  }
}