class PointsEngine {
  static const int cleanupUpload = 10;
  static const int dailyLogin = 5;
  static const int fullInspection = 20;
  static const int weeklyStreak = 50;

  static int total({
    required bool loggedInToday,
    required int uploadedTasks,
    required bool completedInspection,
    required bool hasWeeklyStreak,
  }) {
    return (loggedInToday ? dailyLogin : 0) +
        (uploadedTasks * cleanupUpload) +
        (completedInspection ? fullInspection : 0) +
        (hasWeeklyStreak ? weeklyStreak : 0);
  }
}
