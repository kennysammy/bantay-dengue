import '../models/assessment.dart';
import '../models/app_notification.dart';
import '../models/app_user.dart';
import '../models/cleanup_task.dart';
import '../models/leaderboard_entry.dart';
import '../models/symptom_entry.dart';
import '../models/trivia_item.dart';

abstract class AuthRepository {
  Future<AppUser?> currentUser();
  Future<void> signOut();
}

abstract class UserRepository {
  Future<void> saveProfile(AppUser user);
  Stream<AppUser?> watchProfile(String uid);
}

abstract class AssessmentRepository {
  Future<void> saveAssessment(Assessment assessment);
  Stream<List<Assessment>> watchAssessments(String uid);
}

abstract class SymptomRepository {
  Future<void> saveSymptomEntry(SymptomEntry entry);
  Stream<List<SymptomEntry>> watchEntries(String uid);
}

abstract class CleanupRepository {
  Future<void> saveTask(CleanupTask task);
  Stream<List<CleanupTask>> watchTasks(String uid);
}

abstract class LeaderboardRepository {
  Stream<List<LeaderboardEntry>> watchTop10();
}

abstract class NotificationRepository {
  Stream<List<AppNotification>> watchFeed(String uid);
}

abstract class TriviaRepository {
  Stream<List<TriviaItem>> watchTrivia();
}
