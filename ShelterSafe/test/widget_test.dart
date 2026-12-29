import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sheltersafe/data/disasters_data.dart';
import 'package:sheltersafe/data/learning_data.dart';
import 'package:sheltersafe/data/quiz_data.dart';
import 'package:sheltersafe/data/reference_data.dart';
import 'package:sheltersafe/main.dart';
import 'package:sheltersafe/services/storage_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('Data integrity checks for guides, learning, quiz & contacts', () {
    expect(DisastersData.guides.length, 5);
    expect(LearningData.topics.length, greaterThanOrEqualTo(6));
    expect(QuizData.questions.length, 36);
    for (final q in QuizData.questions) {
      expect(q.options.length, 4);
      expect(q.correctIndex, inInclusiveRange(0, 3));
    }
    expect(
      ReferenceData.emergencyContacts.any((c) => c.number == '112'),
      isTrue,
    );
    expect(
      ReferenceData.emergencyContacts.any((c) => c.number == '1078'),
      isTrue,
    );
  });

  test('AppState register, login, and logout work offline', () async {
    final state = AppState();
    await state.init();

    final regErr = await state.registerUser(
      fullName: 'Priya Sharma',
      email: 'priya@example.com',
      phone: '9876543210',
      region: 'Tamil Nadu',
      password: 'password123',
    );
    expect(regErr, isNull);
    expect(state.isSignedIn, isTrue);
    expect(state.displayName, 'Priya');

    await state.logout();
    expect(state.isSignedIn, isFalse);

    final badErr = await state.loginUser(
      email: 'priya@example.com',
      password: 'wrongpassword',
    );
    expect(badErr, isNotNull);

    final okErr = await state.loginUser(
      email: 'priya@example.com',
      password: 'password123',
    );
    expect(okErr, isNull);
    expect(state.isSignedIn, isTrue);
  });

  testWidgets('Welcome screen renders ShelterSafe logo and actions',
      (WidgetTester tester) async {
    final state = AppState();
    await state.init();

    await tester.pumpWidget(ShelterSafeApp(injectedState: state));
    await tester.pumpAndSettle();

    expect(find.text('ShelterSafe'), findsOneWidget);
    expect(find.text('Create Free Account'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
  });
}
