import 'package:flutter/material.dart';
import '../models/flashcard.dart';

class FlashcardWidget extends StatefulWidget {
  final Flashcard card;
  final bool showAnswer;
  final VoidCallback onTap;

  const FlashcardWidget({
    super.key,
    required this.card,
    required this.showAnswer,
    required this.onTap,
  });

  @override
  State<FlashcardWidget> createState() => _FlashcardWidgetState();
}

class _FlashcardWidgetState extends State<FlashcardWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void didUpdateWidget(FlashcardWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Reset flip when card changes
    if (oldWidget.card != widget.card) {
      _controller.reset();
    }
    // Animate flip when showAnswer changes
    if (oldWidget.showAnswer != widget.showAnswer) {
      if (widget.showAnswer) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          final angle = _animation.value * 3.14159;
          final showFront = angle < 1.5708; // pi/2

          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(angle),
            child: showFront ? _buildFront() : _buildBack(angle),
          );
        },
      ),
    );
  }

  Widget _buildFront() {
    return _CardFace(
      color: Colors.white,
      label: 'QUESTION',
      labelColor: const Color(0xFF6C63FF),
      text: widget.card.question,
      textColor: Colors.black87,
      icon: Icons.help_outline,
      iconColor: const Color(0xFF6C63FF),
      hint: 'Tap to flip',
    );
  }

  Widget _buildBack(double angle) {
    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.identity()..rotateY(3.14159),
      child: _CardFace(
        color: const Color(0xFF6C63FF),
        label: 'ANSWER',
        labelColor: Colors.white70,
        text: widget.card.answer,
        textColor: Colors.white,
        icon: Icons.lightbulb_outline,
        iconColor: Colors.yellow,
        hint: 'Tap to flip back',
      ),
    );
  }
}

class _CardFace extends StatelessWidget {
  final Color color;
  final String label;
  final Color labelColor;
  final String text;
  final Color textColor;
  final IconData icon;
  final Color iconColor;
  final String hint;

  const _CardFace({
    required this.color,
    required this.label,
    required this.labelColor,
    required this.text,
    required this.textColor,
    required this.icon,
    required this.iconColor,
    required this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.all(28),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: iconColor, size: 20),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  color: labelColor,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: textColor,
              fontSize: 20,
              fontWeight: FontWeight.w600,
              height: 1.5,
            ),
          ),
          const Spacer(),
          Text(
            hint,
            style: TextStyle(
              color: textColor.withValues(alpha: 0.45),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
