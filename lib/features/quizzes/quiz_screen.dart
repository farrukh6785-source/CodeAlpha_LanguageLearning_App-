import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../app_theme.dart';
import '../../core/providers/learning_provider.dart';

class QuizScreen extends ConsumerStatefulWidget {
  const QuizScreen({super.key});

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  int _currentQuestionIndex = 0;
  String? _selectedOption;
  int _score = 0;
  bool _isAnswered = false;

  @override
  Widget build(BuildContext context) {
    // 🔗 Hooking directly into the 60 questions from your provider
    final questions = ref.watch(quizProvider);

    // Safety fallback if the data provider list array hasn't initialized
    if (questions.isEmpty) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: AppTheme.accentCyan),
        ),
      );
    }

    final currentQuestion = questions[_currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text("Practice Quiz (${_currentQuestionIndex + 1}/${questions.length})"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Horizontal Progress Indicator
              LinearProgressIndicator(
                value: (_currentQuestionIndex + 1) / questions.length,
                backgroundColor: Colors.white10,
                color: AppTheme.accentCyan,
                minHeight: 6,
                borderRadius: BorderRadius.circular(10),
              ),
              const SizedBox(height: 30),

              // Question UI Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppTheme.surfaceCard,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withOpacity(0.05)),
                ),
                child: Text(
                  currentQuestion.question,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 25),

              // Options Iteration Pipeline Loop
              Expanded(
                child: ListView.builder(
                  itemCount: currentQuestion.options.length,
                  itemBuilder: (context, index) {
                    final option = currentQuestion.options[index];
                    final isSelected = _selectedOption == option;

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppTheme.accentCyan.withOpacity(0.15)
                              : AppTheme.surfaceCard,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isSelected
                                ? AppTheme.accentCyan
                                : Colors.white.withOpacity(0.05),
                            width: 1.5,
                          ),
                        ),
                        child: RadioListTile<String>(
                          title: Text(
                            option,
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.white70,
                              fontSize: 16,
                            ),
                          ),
                          value: option,
                          groupValue: _selectedOption,
                          activeColor: AppTheme.accentCyan,
                          onChanged: _isAnswered
                              ? null
                              : (value) {
                            setState(() {
                              _selectedOption = value;
                            });
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Action Operational Control Footer Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.accentCyan,
                    foregroundColor: AppTheme.primaryDark,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  onPressed: _selectedOption == null
                      ? null
                      : () {
                    if (!_isAnswered) {
                      // Check evaluation context
                      if (_selectedOption == currentQuestion.correctAnswer) {
                        _score++;
                      }
                      setState(() {
                        _isAnswered = true;
                      });
                    } else {
                      // Advance State sequence frame array context tree index
                      if (_currentQuestionIndex < questions.length - 1) {
                        setState(() {
                          _currentQuestionIndex++;
                          _selectedOption = null;
                          _isAnswered = false;
                        });
                      } else {
                        // Display Completed Score Metrics Dialog Framework block
                        _showResultsDialog(context, questions.length);
                      }
                    }
                  },
                  child: Text(
                    _isAnswered
                        ? (_currentQuestionIndex == questions.length - 1 ? "Finish Quiz" : "Next Question")
                        : "Submit Answer",
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showResultsDialog(BuildContext context, int totalQuestions) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.surfaceCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text("Quiz Completed! 🎉", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        content: Text(
          "You scored $_score out of $totalQuestions answers correctly.",
          style: const TextStyle(color: Colors.white70, fontSize: 16),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close Dialog
              Navigator.pop(context); // Return back home safely to Dashboard Screen
            },
            child: const Text("Return Home", style: TextStyle(color: AppTheme.accentCyan, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}