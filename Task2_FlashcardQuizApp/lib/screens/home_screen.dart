import 'package:flutter/material.dart';
import '../models/flashcard.dart';
import '../services/flashcard_storage.dart';
import '../widgets/flip_card.dart';
import 'add_edit_flashcard_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Flashcard> _flashcards = [];
  int _currentIndex = 0;
  bool _showAnswer = false;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCards();
  }

  Future<void> _loadCards() async {
    final cards = await FlashcardStorage.loadFlashcards();
    setState(() {
      _flashcards = cards;
      _isLoading = false;
    });
  }

  Future<void> _persist() async {
    await FlashcardStorage.saveFlashcards(_flashcards);
  }

  void _nextCard() {
    if (_flashcards.isEmpty) return;
    setState(() {
      _currentIndex = (_currentIndex + 1) % _flashcards.length;
      _showAnswer = false;
    });
  }

  void _previousCard() {
    if (_flashcards.isEmpty) return;
    setState(() {
      _currentIndex =
          (_currentIndex - 1 + _flashcards.length) % _flashcards.length;
      _showAnswer = false;
    });
  }

  void _toggleAnswer() {
    setState(() => _showAnswer = !_showAnswer);
  }

  Future<void> _addCard() async {
    final newCard = await Navigator.of(context).push<Flashcard>(
      MaterialPageRoute(builder: (_) => const AddEditFlashcardScreen()),
    );
    if (newCard == null) return;

    setState(() {
      _flashcards.add(newCard);
      _currentIndex = _flashcards.length - 1;
      _showAnswer = false;
    });
    await _persist();
  }

  Future<void> _editCard() async {
    if (_flashcards.isEmpty) return;
    final edited = await Navigator.of(context).push<Flashcard>(
      MaterialPageRoute(
        builder: (_) =>
            AddEditFlashcardScreen(flashcard: _flashcards[_currentIndex]),
      ),
    );
    if (edited == null) return;

    setState(() {
      _flashcards[_currentIndex] = edited;
    });
    await _persist();
  }

  Future<void> _deleteCard() async {
    if (_flashcards.isEmpty) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Flashcard'),
        content: const Text('Are you sure you want to delete this card?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    setState(() {
      _flashcards.removeAt(_currentIndex);
      if (_currentIndex >= _flashcards.length) {
        _currentIndex = _flashcards.isEmpty ? 0 : _flashcards.length - 1;
      }
      _showAnswer = false;
    });
    await _persist();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final hasCards = _flashcards.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flashcard Quiz'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: hasCards ? _editCard : null,
            icon: const Icon(Icons.edit_outlined),
            tooltip: 'Edit card',
          ),
          IconButton(
            onPressed: hasCards ? _deleteCard : null,
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Delete card',
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: hasCards
              ? Column(
            children: [
              Text(
                'Card ${_currentIndex + 1} of ${_flashcards.length}',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: Center(
                  child: GestureDetector(
                    onTap: _toggleAnswer,
                    child: FlipCard(
                      question: _flashcards[_currentIndex].question,
                      answer: _flashcards[_currentIndex].answer,
                      showAnswer: _showAnswer,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              FilledButton.tonalIcon(
                onPressed: _toggleAnswer,
                icon: Icon(_showAnswer
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined),
                label: Text(_showAnswer ? 'Hide Answer' : 'Show Answer'),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OutlinedButton.icon(
                    onPressed: _previousCard,
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Previous'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 14),
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: _nextCard,
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text('Next'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 14),
                    ),
                  ),
                ],
              ),
              // Reserves space so the floating add button never
              // overlaps the Previous/Next row above it.
              const SizedBox(height: 88),
            ],
          )
              : Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.style_outlined,
                    size: 64, color: Colors.grey[400]),
                const SizedBox(height: 16),
                Text(
                  'No flashcards yet.\nTap + to add your first card.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: FloatingActionButton.extended(
          onPressed: _addCard,
          tooltip: 'Add flashcard',
          icon: const Icon(Icons.add),
          label: const Text('Add Card'),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}