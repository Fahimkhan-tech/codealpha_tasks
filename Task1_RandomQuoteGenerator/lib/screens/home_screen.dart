import 'dart:math';
import 'package:flutter/material.dart';
import '../data/quotes_data.dart';
import '../models/quote.dart';
import '../widgets/quote_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Random _random = Random();
  late Quote _currentQuote;

  @override
  void initState() {
    super.initState();
    // Show a random quote as soon as the app opens.
    // No previous quote exists yet, so nothing needs to be excluded.
    _currentQuote = _pickRandomQuote(exclude: null);
  }

  /// Picks a random quote. If [exclude] is provided and there's more than
  /// one quote available, it avoids picking that exact quote again so the
  /// same quote doesn't show twice in a row.
  Quote _pickRandomQuote({required Quote? exclude}) {
    final quotes = QuotesData.quotes;

    if (quotes.length == 1 || exclude == null) {
      return quotes[_random.nextInt(quotes.length)];
    }

    Quote next;
    do {
      next = quotes[_random.nextInt(quotes.length)];
    } while (next.text == exclude.text);

    return next;
  }

  void _showNewQuote() {
    setState(() {
      _currentQuote = _pickRandomQuote(exclude: _currentQuote);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const Spacer(flex: 2),
              Icon(
                Icons.auto_awesome_rounded,
                size: 32,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(height: 8),
              Text(
                'Quote of the Moment',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: Colors.grey[600],
                  letterSpacing: 1.2,
                ),
              ),
              const Spacer(flex: 1),
              QuoteCard(quote: _currentQuote),
              const Spacer(flex: 2),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _showNewQuote,
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('New Quote'),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const Spacer(flex: 1),
            ],
          ),
        ),
      ),
    );
  }
}