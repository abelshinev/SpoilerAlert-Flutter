class UserSettings {
  final String alertLevel;
  final String alertTiming;
  final String alertFrequency;
  final int updateFrequencyHours;

  UserSettings({
    required this.alertLevel,
    required this.alertTiming,
    required this.alertFrequency,
    required this.updateFrequencyHours,
  });

  factory UserSettings.fromJson(Map<String, dynamic> json) {
    return UserSettings(
      alertLevel: json['alert_level'],
      alertTiming: json['alert_timing'],
      alertFrequency: json['alert_frequency'],
      updateFrequencyHours: json['update_frequency_hours'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'alert_level': alertLevel,
      'alert_timing': alertTiming,
      'alert_frequency': alertFrequency,
      'update_frequency_hours': updateFrequencyHours,
    };
  }
}