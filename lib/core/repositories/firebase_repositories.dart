import '../models/assessment.dart';
import '../models/app_notification.dart';
import '../models/app_user.dart';
import '../models/cleanup_task.dart';
import '../models/leaderboard_entry.dart';
import '../models/symptom_entry.dart';
import '../models/trivia_item.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import 'repository_interfaces.dart';

class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository(this._authService, this._firestoreService);
  final AuthService _authService;
  final FirestoreService _firestoreService;

  @override
  Future<AppUser?> currentUser() async {
    final user = _authService.currentUser;
    if (user == null) return null;
    final doc = await _firestoreService.users.doc(user.uid).get();
    if (!doc.exists || doc.data() == null) return null;
    return AppUser.fromMap(doc.id, doc.data()!);
  }

  @override
  Future<void> signOut() => _authService.signOut();
}

class FirebaseUserRepository implements UserRepository {
  FirebaseUserRepository(this._firestoreService);
  final FirestoreService _firestoreService;

  @override
  Future<void> saveProfile(AppUser user) => _firestoreService.saveUser(user);

  @override
  Stream<AppUser?> watchProfile(String uid) => _firestoreService.watchUser(uid);
}

class FirebaseAssessmentRepository implements AssessmentRepository {
  FirebaseAssessmentRepository(this._firestoreService);
  final FirestoreService _firestoreService;

  @override
  Future<void> saveAssessment(Assessment assessment) => _firestoreService.saveAssessment(assessment);

  @override
  Stream<List<Assessment>> watchAssessments(String uid) => _firestoreService.watchAssessments(uid);
}

class FirebaseSymptomRepository implements SymptomRepository {
  FirebaseSymptomRepository(this._firestoreService);
  final FirestoreService _firestoreService;

  @override
  Future<void> saveSymptomEntry(SymptomEntry entry) => _firestoreService.saveSymptom(entry);

  @override
  Stream<List<SymptomEntry>> watchEntries(String uid) => _firestoreService.watchSymptoms(uid);
}

class FirebaseCleanupRepository implements CleanupRepository {
  FirebaseCleanupRepository(this._firestoreService);
  final FirestoreService _firestoreService;

  @override
  Future<void> saveTask(CleanupTask task) => _firestoreService.saveCleanupTask(task);

  @override
  Stream<List<CleanupTask>> watchTasks(String uid) => _firestoreService.watchCleanupTasks(uid);
}

class FirebaseLeaderboardRepository implements LeaderboardRepository {
  FirebaseLeaderboardRepository(this._firestoreService);
  final FirestoreService _firestoreService;

  @override
  Stream<List<LeaderboardEntry>> watchTop10() => _firestoreService.watchTopLeaderboard();
}

class FirebaseNotificationRepository implements NotificationRepository {
  FirebaseNotificationRepository(this._firestoreService);
  final FirestoreService _firestoreService;

  @override
  Stream<List<AppNotification>> watchFeed(String uid) => _firestoreService.watchNotifications(uid);
}

class FirebaseTriviaRepository implements TriviaRepository {
  FirebaseTriviaRepository(this._firestoreService);
  final FirestoreService _firestoreService;

  @override
  Stream<List<TriviaItem>> watchTrivia() => _firestoreService.watchTrivia();
}
