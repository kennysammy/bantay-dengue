import 'package:cloud_firestore/cloud_firestore.dart';

import '../config/firestore_collections.dart';
import '../models/app_notification.dart';
import '../models/app_user.dart';
import '../models/assessment.dart';
import '../models/cleanup_task.dart';
import '../models/leaderboard_entry.dart';
import '../models/symptom_entry.dart';
import '../models/trivia_item.dart';

class FirestoreService {
  FirestoreService(this._db);
  final FirebaseFirestore _db;

  CollectionReference<Map<String, dynamic>> get users => _db.collection(FirestoreCollections.users);
  CollectionReference<Map<String, dynamic>> get assessments => _db.collection(FirestoreCollections.assessments);
  CollectionReference<Map<String, dynamic>> get symptoms => _db.collection(FirestoreCollections.symptoms);
  CollectionReference<Map<String, dynamic>> get cleanupTasks => _db.collection(FirestoreCollections.cleanupTasks);
  CollectionReference<Map<String, dynamic>> get leaderboard => _db.collection(FirestoreCollections.leaderboard);
  CollectionReference<Map<String, dynamic>> get notifications => _db.collection(FirestoreCollections.notifications);
  CollectionReference<Map<String, dynamic>> get trivia => _db.collection(FirestoreCollections.trivia);

  Future<void> saveUser(AppUser user) => users.doc(user.id).set(user.toMap(), SetOptions(merge: true));

  Stream<AppUser?> watchUser(String uid) => users.doc(uid).snapshots().map((doc) {
        if (!doc.exists || doc.data() == null) return null;
        return AppUser.fromMap(doc.id, doc.data()!);
      });

  Future<void> saveAssessment(Assessment assessment) => assessments.add(assessment.toMap());

  Stream<List<Assessment>> watchAssessments(String uid) => assessments
      .where('userId', isEqualTo: uid)
      .orderBy('createdAt', descending: true)
      .snapshots()
      .map((q) => q.docs.map((d) => Assessment.fromMap(d.id, d.data())).toList());

  Future<void> saveSymptom(SymptomEntry entry) => symptoms.add(entry.toMap());

  Stream<List<SymptomEntry>> watchSymptoms(String uid) => symptoms
      .where('userId', isEqualTo: uid)
      .orderBy('createdAt', descending: true)
      .snapshots()
      .map((q) => q.docs.map((d) => SymptomEntry.fromMap(d.id, d.data())).toList());

  Future<void> saveCleanupTask(CleanupTask task) => cleanupTasks.add(task.toMap());

  Stream<List<CleanupTask>> watchCleanupTasks(String uid) => cleanupTasks
      .where('userId', isEqualTo: uid)
      .orderBy('createdAt', descending: true)
      .snapshots()
      .map((q) => q.docs.map((d) => CleanupTask.fromMap(d.id, d.data())).toList());

  Stream<List<LeaderboardEntry>> watchTopLeaderboard() => leaderboard
      .orderBy('points', descending: true)
      .limit(10)
      .snapshots()
      .map((q) => q.docs.map((d) => LeaderboardEntry.fromMap(d.data())).toList());

  Stream<List<AppNotification>> watchNotifications(String uid) => notifications
      .where('targetUserId', whereIn: [uid, 'all'])
      .orderBy('createdAt', descending: true)
      .snapshots()
      .map((q) => q.docs.map((d) => AppNotification.fromMap(d.id, d.data())).toList());

  Stream<List<TriviaItem>> watchTrivia() => trivia.snapshots().map((q) => q.docs.map((d) => TriviaItem.fromMap(d.id, d.data())).toList());
}
