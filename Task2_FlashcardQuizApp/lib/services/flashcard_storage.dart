import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/flashcard.dart';

/// Handles saving and loading flashcards from local device storage
/// so the user's cards persist between app launches.
class FlashcardStorage {
  static const String _storageKey = 'flashcards_data';

  static Future<List<Flashcard>> loadFlashcards() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString(_storageKey);

    if (data == null || data.isEmpty) {
      return _defaultFlashcards();
    }

    final List<dynamic> decoded = jsonDecode(data) as List<dynamic>;
    return decoded
        .map((item) => Flashcard.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  static Future<void> saveFlashcards(List<Flashcard> flashcards) async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded =
        jsonEncode(flashcards.map((card) => card.toJson()).toList());
    await prefs.setString(_storageKey, encoded);
  }

  /// A few starter cards so the app isn't empty on first launch.
  static List<Flashcard> _defaultFlashcards() {
    return [
      Flashcard(
        id: '1',
        question: 'What is the capital of France?',
        answer: 'Paris',
      ),
      Flashcard(
        id: '2',
        question: 'What does CPU stand for?',
        answer: 'Central Processing Unit',
      ),
      Flashcard(
        id: '3',
        question: '2 + 2 x 2 = ?',
        answer: '6 (multiplication before addition)',
      ),
    ];
  }
}
