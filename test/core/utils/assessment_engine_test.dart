import 'package:bantay_dengue/core/utils/assessment_engine.dart';
import 'package:bantay_dengue/core/utils/points_engine.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('lifestyle risk returns HIGH on many risky answers', () {
    final result = AssessmentEngine.evaluateLifestyleRisk({
      'Do you leave water containers uncovered?': true,
      'Is there stagnant water near your home?': true,
      'Is your area flood-prone?': true,
      'Is your house near rivers or forests?': true,
      'How often do you clean your surroundings?': true,
      'Do you use mosquito repellant?': true,
      'Are your windows screened?': true,
      'Do you properly dispose of garbage?': true,
      'Are there open drainage systems nearby?': true,
      'Are there many mosquitoes in your area?': true,
    });

    expect(result.label, 'HIGH');
    expect(result.percent, 100);
  });

  test('symptom engine returns RED for severe symptoms', () {
    final code = AssessmentEngine.evaluateSymptomCode(
      severeSymptoms: ['Difficulty breathing'],
      symptoms: const [],
      temperature: 37.0,
      severity: 2,
    );
    expect(code, 'RED');
  });

  test('points engine follows configured scoring', () {
    final total = PointsEngine.total(
      loggedInToday: true,
      uploadedTasks: 3,
      completedInspection: true,
      hasWeeklyStreak: false,
    );

    expect(total, 55);
  });
}
