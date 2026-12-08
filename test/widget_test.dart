import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mystic_khmer/main.dart';
import 'package:mystic_khmer/models/reading.dart';
import 'package:mystic_khmer/services/app_store.dart';
import 'package:mystic_khmer/services/reading_engine.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('Reading serializes and restores favorite state', () {
    const reading = Reading(
      id: 'abc', category: 'khmer', title: 'Test', body: 'Body',
      createdAt: '2026-11-16 09:00', isFavorite: true,
    );
    final restored = Reading.fromJson(reading.toJson());
    expect(restored.id, 'abc');
    expect(restored.isFavorite, isTrue);
    expect(restored.body, 'Body');
  });

  test('Daily reflection is deterministic for the same weekday', () async {
    final prefs = await SharedPreferences.getInstance();
    final store = AppStore(prefs);
    final day = DateTime(2026, 11, 16);
    expect(ReadingEngine.daily(store, day), ReadingEngine.daily(store, day));
    expect(ReadingEngine.daily(store, day), isNotEmpty);
  });

  test('Profile data and reading history persist in the local store', () async {
    final prefs = await SharedPreferences.getInstance();
    final store = AppStore(prefs);
    await store.saveProfile(name: 'Test User', date: '1990-05-10', time: '08:30', place: 'Phnom Penh', gender: 'other');
    await store.addReading(const Reading(id: '1', category: 'khmer', title: 'Reading', body: 'Reflection', createdAt: '2026-11-16'));
    final restored = AppStore(prefs);
    expect(restored.name, 'Test User');
    expect(restored.birthDate, '1990-05-10');
    expect(restored.history, hasLength(1));
  });

  test('Favorites can be toggled and history can be cleared', () async {
    final prefs = await SharedPreferences.getInstance();
    final store = AppStore(prefs);
    await store.addReading(const Reading(id: 'fav', category: 'love', title: 'Saved', body: 'Body', createdAt: 'today'));
    await store.toggleFavorite('fav');
    expect(store.favoriteCount, 1);
    await store.clearHistory();
    expect(store.history, isEmpty);
  });

  test('Chinese zodiac preview identifies the 1996 Rat cycle year in Khmer and English', () async {
    final prefs = await SharedPreferences.getInstance();
    final store = AppStore(prefs);
    await store.saveProfile(name: 'Test', date: '1996-06-10', time: '', place: '', gender: '');

    // The default app language is Khmer, so verify the localized animal name.
    final khmerReading = ReadingEngine.generate(
      store: store, category: 'zodiac', answers: const {},
    );
    expect(khmerReading.body, contains('កណ្តុរ'));

    // Verify that the same cycle is also correctly localized in English.
    await store.setLanguage('en');
    final englishReading = ReadingEngine.generate(
      store: store, category: 'zodiac', answers: const {},
    );
    expect(englishReading.body, contains('Rat'));
  });

  testWidgets('App shell shows MYSTIC KHMER and navigation', (tester) async {
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(MysticKhmerApp(store: AppStore(prefs)));
    await tester.pumpAndSettle();
    expect(find.text('MYSTIC KHMER'), findsOneWidget);
    expect(find.text('ទំព័រដើម'), findsOneWidget);
  });
}
