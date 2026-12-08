import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/reading.dart';

class AppStore extends ChangeNotifier {
  AppStore(this.prefs) {
    language = prefs.getString('language') ?? 'km';
    name = prefs.getString('name') ?? '';
    birthDate = prefs.getString('birthDate') ?? '';
    birthTime = prefs.getString('birthTime') ?? '';
    birthplace = prefs.getString('birthplace') ?? '';
    gender = prefs.getString('gender') ?? '';
    history = (prefs.getStringList('history') ?? <String>[]).map((raw) {
      try {
        return Reading.fromJson(jsonDecode(raw) as Map<String, dynamic>);
      } catch (_) {
        return null;
      }
    }).whereType<Reading>().toList();
  }

  final SharedPreferences prefs;
  late String language;
  String name = '';
  String birthDate = '';
  String birthTime = '';
  String birthplace = '';
  String gender = '';
  List<Reading> history = [];

  bool get hasBirthDate => DateTime.tryParse(birthDate) != null;
  int get favoriteCount => history.where((r) => r.isFavorite).length;

  Future<void> setLanguage(String value) async {
    language = value;
    await prefs.setString('language', value);
    notifyListeners();
  }

  Future<void> saveProfile({
    required String name,
    required String date,
    required String time,
    required String place,
    required String gender,
  }) async {
    this.name = name.trim();
    birthDate = date;
    birthTime = time;
    birthplace = place.trim();
    this.gender = gender;
    await prefs.setString('name', this.name);
    await prefs.setString('birthDate', birthDate);
    await prefs.setString('birthTime', birthTime);
    await prefs.setString('birthplace', birthplace);
    await prefs.setString('gender', gender);
    notifyListeners();
  }

  Future<void> addReading(Reading reading) async {
    history.removeWhere((r) => r.id == reading.id);
    history.insert(0, reading);
    if (history.length > 300) history = history.take(300).toList();
    await _persistHistory();
    notifyListeners();
  }

  Future<void> deleteReading(String id) async {
    history.removeWhere((r) => r.id == id);
    await _persistHistory();
    notifyListeners();
  }

  Future<void> toggleFavorite(String id) async {
    history = history.map((r) => r.id == id ? r.copyWith(isFavorite: !r.isFavorite) : r).toList();
    await _persistHistory();
    notifyListeners();
  }

  Future<void> clearHistory() async {
    history.clear();
    await _persistHistory();
    notifyListeners();
  }

  Future<void> _persistHistory() async {
    await prefs.setStringList('history', history.map((r) => jsonEncode(r.toJson())).toList());
  }

  String exportJson() => const JsonEncoder.withIndent('  ').convert({
        'format': 'mystic-khmer-backup-v1',
        'exportedAt': DateTime.now().toIso8601String(),
        'profile': {
          'name': name,
          'birthDate': birthDate,
          'birthTime': birthTime,
          'birthplace': birthplace,
          'gender': gender,
        },
        'history': history.map((r) => r.toJson()).toList(),
      });

  Future<void> resetLocalData() async {
    await prefs.clear();
    language = 'km';
    name = '';
    birthDate = '';
    birthTime = '';
    birthplace = '';
    gender = '';
    history.clear();
    notifyListeners();
  }
}
