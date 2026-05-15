import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../repositories/firebase_repositories.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../services/maps_service.dart';
import '../services/notification_service.dart';
import '../services/local_cache_service.dart';
import '../services/storage_service.dart';
import '../services/weather_service.dart';

final localeProvider = StateProvider<Locale>((_) => const Locale('en'));
final themeModeProvider = StateProvider<ThemeMode>((_) => ThemeMode.light);

final firebaseAuthProvider = Provider<FirebaseAuth>((_) => FirebaseAuth.instance);
final firestoreProvider = Provider<FirebaseFirestore>((_) => FirebaseFirestore.instance);
final storageProvider = Provider<FirebaseStorage>((_) => FirebaseStorage.instance);
final fcmProvider = Provider<FirebaseMessaging>((_) => FirebaseMessaging.instance);

final authServiceProvider = Provider<AuthService>((ref) => AuthService(ref.watch(firebaseAuthProvider)));
final firestoreServiceProvider = Provider<FirestoreService>((ref) => FirestoreService(ref.watch(firestoreProvider)));
final storageServiceProvider = Provider<StorageService>((ref) => StorageService(ref.watch(storageProvider)));
final notificationServiceProvider = Provider<NotificationService>((_) => NotificationService());
final weatherServiceProvider = Provider<WeatherService>((_) => StubWeatherService());
final mapsServiceProvider = Provider<MapsService>((_) => MapsService());
final localCacheServiceProvider = Provider<LocalCacheService>((_) => LocalCacheService());

final authStateProvider = StreamProvider<User?>((ref) => ref.watch(authServiceProvider).authState);

final authRepositoryProvider = Provider((ref) => FirebaseAuthRepository(ref.watch(authServiceProvider), ref.watch(firestoreServiceProvider)));
final userRepositoryProvider = Provider((ref) => FirebaseUserRepository(ref.watch(firestoreServiceProvider)));
final assessmentRepositoryProvider = Provider((ref) => FirebaseAssessmentRepository(ref.watch(firestoreServiceProvider)));
final symptomRepositoryProvider = Provider((ref) => FirebaseSymptomRepository(ref.watch(firestoreServiceProvider)));
final cleanupRepositoryProvider = Provider((ref) => FirebaseCleanupRepository(ref.watch(firestoreServiceProvider)));
final leaderboardRepositoryProvider = Provider((ref) => FirebaseLeaderboardRepository(ref.watch(firestoreServiceProvider)));
final appNotificationRepositoryProvider = Provider((ref) => FirebaseNotificationRepository(ref.watch(firestoreServiceProvider)));
final triviaRepositoryProvider = Provider((ref) => FirebaseTriviaRepository(ref.watch(firestoreServiceProvider)));
