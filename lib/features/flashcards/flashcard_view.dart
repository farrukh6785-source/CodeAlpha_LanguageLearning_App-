import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../../app_theme.dart';
import '../../core/models/language_models.dart';

class FlashcardView extends StatefulWidget {
  final VocabularyWord word;
  const FlashcardView({super.key, required this.word});

  @override
  State<FlashcardView> createState() => _FlashcardViewState();
}

class _FlashcardViewState extends State<FlashcardView> {
  bool _showFront = true;
  final FlutterTts _flutterTts = FlutterTts();

  void _speak(String text) async {
    await _flutterTts.setLanguage("es-ES"); // Swap to your target language code (e.g., 'fr-FR', 'de-DE')
    await _flutterTts.setPitch(1.0);
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _showFront = !_showFront;
        });
      },
      child: TweenAnimationBuilder(
        tween: Tween<double>(begin: 0, end: _showFront ? 0 : pi),
        duration: const Duration(milliseconds: 500),
        builder: (context, double val, __) {
          // Calculate running angle to dynamically swap front/back text layout safely mid-rotation
          final isBackView = val >= pi / 2;
          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001) // Depth perspective
              ..rotateY(val),
            child: Container(
              width: double.infinity,
              height: 380,
              decoration: BoxDecoration(
                color: AppTheme.surfaceCard,
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  )
                ],
                border: Border.all(color: _showFront ? AppTheme.accentCyan.withOpacity(0.2) : AppTheme.accentPurple.withOpacity(0.2)),
              ),
              child: isBackView
                  ? Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()..rotateY(pi), // Invert inner child so text reads properly
                child: _buildBackCard(),
              )
                  : _buildFrontCard(),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFrontCard() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            icon: const Icon(Icons.volume_up, color: AppTheme.accentCyan, size: 36),
            onPressed: () => _speak(widget.word.originalWord),
          ),
          const SizedBox(height: 15),
          Text(widget.word.originalWord, style: const TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 8),
          Text(widget.word.pronunciationHint, style: const TextStyle(fontSize: 16, color: AppTheme.accentCyan, fontStyle: FontStyle.italic)),
          const Spacer(),
          const Text("Tap card to reveal translation", style: TextStyle(fontSize: 12, color: AppTheme.textMuted)),
        ],
      ),
    );
  }

  Widget _buildBackCard() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("TRANSLATION", style: TextStyle(letterSpacing: 1.5, color: AppTheme.accentPurple, fontWeight: FontWeight.bold, fontSize: 13)),
          const SizedBox(height: 15),
          Text(widget.word.translation, style: const TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.03), borderRadius: BorderRadius.circular(12)),
            child: Text(
              '"${widget.word.exampleSentence}"',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 15, fontStyle: FontStyle.italic, color: AppTheme.textMuted),
            ),
          ),
          const Spacer(),
          const Text("Tap to see word again", style: TextStyle(fontSize: 12, color: AppTheme.textMuted)),
        ],
      ),
    );
  }
}