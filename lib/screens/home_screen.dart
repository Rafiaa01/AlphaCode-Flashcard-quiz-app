import 'package:flutter/material.dart';
import '../models/flashcard.dart';
import '../widgets/flashcard_widget.dart';
import 'add_edit_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Flashcard> _cards = [
    Flashcard(question: 'What is Flutter?', answer: 'Flutter is Google\'s UI toolkit for building natively compiled apps from a single codebase.'),
    Flashcard(question: 'What language does Flutter use?', answer: 'Dart'),
    Flashcard(question: 'What is a Widget in Flutter?', answer: 'A Widget is the basic building block of Flutter UI. Everything is a widget!'),
    Flashcard(question: 'What is setState()?', answer: 'setState() notifies the framework that the internal state of a widget has changed, triggering a rebuild.'),
  ];

  int _currentIndex = 0;
  bool _showAnswer = false;

  void _next() {
    setState(() {
      _currentIndex = (_currentIndex + 1) % _cards.length;
      _showAnswer = false;
    });
  }

  void _previous() {
    setState(() {
      _currentIndex = (_currentIndex - 1 + _cards.length) % _cards.length;
      _showAnswer = false;
    });
  }

  void _toggleAnswer() {
    setState(() => _showAnswer = !_showAnswer);
  }

  void _deleteCard(int index) {
    setState(() {
      _cards.removeAt(index);
      if (_cards.isEmpty) {
        _currentIndex = 0;
      } else {
        _currentIndex = _currentIndex % _cards.length;
      }
      _showAnswer = false;
    });
  }

  void _openAddEdit({Flashcard? card, int? index}) async {
    final result = await Navigator.push<Flashcard>(
      context,
      MaterialPageRoute(
        builder: (_) => AddEditScreen(card: card),
      ),
    );
    if (result != null) {
      setState(() {
        if (index != null) {
          _cards[index] = result;
        } else {
          _cards.add(result);
          _currentIndex = _cards.length - 1;
        }
        _showAnswer = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasCards = _cards.isNotEmpty;

    return Scaffold(
      backgroundColor: const Color(0xFFF0EFFF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6C63FF),
        foregroundColor: Colors.white,
        title: const Text(
          '📚 Flashcard Quiz',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        centerTitle: true,
        actions: [
          if (hasCards)
            IconButton(
              icon: const Icon(Icons.edit),
              tooltip: 'Edit Card',
              onPressed: () => _openAddEdit(
                card: _cards[_currentIndex],
                index: _currentIndex,
              ),
            ),
          if (hasCards)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: 'Delete Card',
              onPressed: () => _confirmDelete(context),
            ),
        ],
      ),
      body: hasCards
          ? Column(
              children: [
                // Progress indicator
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Card ${_currentIndex + 1} of ${_cards.length}',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: const Color(0xFF6C63FF),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      LinearProgressIndicator(
                        value: (_currentIndex + 1) / _cards.length,
                        backgroundColor: Colors.purple.shade100,
                        color: const Color(0xFF6C63FF),
                        minHeight: 8,
                        borderRadius: BorderRadius.circular(4),
                      ).let((w) => SizedBox(width: 160, child: w)),
                    ],
                  ),
                ),

                // Flashcard
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: FlashcardWidget(
                      card: _cards[_currentIndex],
                      showAnswer: _showAnswer,
                      onTap: _toggleAnswer,
                    ),
                  ),
                ),

                // Show Answer button
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _toggleAnswer,
                      icon: Icon(_showAnswer ? Icons.visibility_off : Icons.visibility),
                      label: Text(
                        _showAnswer ? 'Hide Answer' : 'Show Answer',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6C63FF),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                ),

                // Navigation buttons
                Padding(
                  padding: const EdgeInsets.only(bottom: 28, left: 24, right: 24),
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _previous,
                          icon: const Icon(Icons.arrow_back_ios_new, size: 16),
                          label: const Text('Previous', style: TextStyle(fontSize: 15)),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFF6C63FF),
                            side: const BorderSide(color: Color(0xFF6C63FF), width: 2),
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _next,
                          icon: const Icon(Icons.arrow_forward_ios, size: 16),
                          label: const Text('Next', style: TextStyle(fontSize: 15)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF6C63FF),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            )
          : Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.style_outlined, size: 80, color: Color(0xFF6C63FF)),
                  const SizedBox(height: 16),
                  const Text(
                    'No flashcards yet!',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black54),
                  ),
                  const SizedBox(height: 8),
                  const Text('Tap + to add your first card', style: TextStyle(color: Colors.black45)),
                ],
              ),
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openAddEdit(),
        backgroundColor: const Color(0xFF6C63FF),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Add Card', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Card?'),
        content: const Text('This flashcard will be permanently deleted.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              _deleteCard(_currentIndex);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}

extension on Widget {
  Widget let(Widget Function(Widget) fn) => fn(this);
}
