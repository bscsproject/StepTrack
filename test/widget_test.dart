import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:step_track/main.dart';
import 'package:step_track/model/user_model.dart';
import 'package:step_track/model/user_step_model.dart';
import 'package:step_track/themes/step_track_theme.dart';

void main() {
  testWidgets('StartupErrorApp renders error message', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const StartupErrorApp(error: 'Test error'));

    expect(find.textContaining('StepTrack could not start.'), findsOneWidget);
    expect(find.textContaining('Test error'), findsOneWidget);
  });

  test('UserModel serializes and deserializes cleanly', () {
    final now = DateTime.utc(2026, 12, 4, 12, 0);
    final user = UserModel(
      uid: 'uid_123',
      name: 'Ali',
      email: 'ali@example.com',
      description: 'Daily walker',
      avatarColorValue: 0xFF4FD0F8,
      subscribeNewsletter: false,
      isOnboardingCompleted: true,
      createdAt: now,
    );

    final restored = UserModel.fromMap(user.toMap());
    expect(restored.uid, 'uid_123');
    expect(restored.name, 'Ali');
    expect(restored.email, 'ali@example.com');
    expect(restored.isOnboardingCompleted, isTrue);
    expect(restored.subscribeNewsletter, isFalse);
    expect(restored.avatarColorValue, 0xFF4FD0F8);
  });

  test('UserStepProfile computes progress and remaining steps', () {
    final profile = UserStepProfile(
      uid: 'u1',
      name: 'Walker',
      email: 'w@example.com',
      dailyGoal: 6000,
      todaySteps: 1500,
    );

    expect(profile.goalProgress, closeTo(0.25, 0.001));
    expect(profile.remainingSteps, 4500);
    expect(profile.todayActiveMinutes, 15);
  });

  testWidgets('StepTrackPalette resolves light and dark modes', (
    WidgetTester tester,
  ) async {
    late StepTrackPalette darkPal;
    late StepTrackPalette lightPal;

    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) {
            darkPal = StepTrackPalette.resolve(
              context,
              themeMode: 'dark',
              accent: const Color(0xFF4FD0F8),
            );
            lightPal = StepTrackPalette.resolve(
              context,
              themeMode: 'light',
              accent: const Color(0xFF4FD0F8),
            );
            return const SizedBox.shrink();
          },
        ),
      ),
    );

    expect(darkPal.isLight, isFalse);
    expect(lightPal.isLight, isTrue);
  });
}
