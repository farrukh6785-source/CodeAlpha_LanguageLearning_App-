import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import '../../app_theme.dart';
import '../../core/providers/learning_provider.dart';

// Navigation Targets & Data Models
import '../flashcards/flashcard_view.dart';
import '../../core/models/language_models.dart';
import '../quizzes/quiz_screen.dart';

// Changed to ConsumerStatefulWidget to track the picked profile image local state
class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  File? _profileImage;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery, // Opens the device native gallery picker window
        maxWidth: 500,
        maxHeight: 500,
        imageQuality: 85,
      );

      if (pickedFile != null) {
        setState(() {
          _profileImage = File(pickedFile.path);
        });
      }
    } catch (e) {
      debugPrint("Error browsing profile image: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    // Watch the state notifier array stream safely
    final wordsList = ref.watch(learningProvider.notifier).state;
    final quizQuestions = ref.watch(quizProvider);

    // Filter dynamic collections to pass into target screens
    final vocabularyItems = wordsList.where((w) => w.category == "Vocabulary").toList();
    final grammarItems = wordsList.where((w) => w.category == "Grammar").toList();
    final phrasesItems = wordsList.where((w) => w.category == "Phrases").toList();

    // Text metrics display gauges
    final String displayVocab = vocabularyItems.isNotEmpty ? "${vocabularyItems.length} Items" : "20 Items";
    final String displayGrammar = grammarItems.isNotEmpty ? "${grammarItems.length} Items" : "25 Items";
    final String displayPhrases = phrasesItems.isNotEmpty ? "${phrasesItems.length} Items" : "50 Items";
    final String displayQuizzes = quizQuestions.isNotEmpty ? "${quizQuestions.length} Practice" : "60 Practice";

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Hello, Learner!",
                          style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 26),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Ready to master a new language today?",
                          style: Theme.of(context).textTheme.bodyMedium,
                          softWrap: true,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),

                  // 🟢 INTERACTIVE AVATAR (Allows profile picture selection via browsing)
                  GestureDetector(
                    onTap: _pickImage,
                    child: CircleAvatar(
                      radius: 26,
                      backgroundColor: AppTheme.accentCyan,
                      backgroundImage: _profileImage != null ? FileImage(_profileImage!) : null,
                      child: _profileImage == null
                          ? const Icon(Icons.person, color: AppTheme.primaryDark, size: 28)
                          : null,
                    ),
                  )
                ],
              ),

              const SizedBox(height: 24),

              // Progress Card
              _buildProgressCard(context),
              const SizedBox(height: 35),

              // Category Header
              Text("Learning Modules", style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 15),

              // Categories Grid
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.05,
                  children: [
                    _buildCategoryCard(context, "Vocabulary", Icons.translate, AppTheme.accentCyan, displayVocab, vocabularyItems),
                    _buildCategoryCard(context, "Grammar", Icons.g_translate, AppTheme.accentPurple, displayGrammar, grammarItems),
                    _buildCategoryCard(context, "Phrases", Icons.chat_bubble_outline, Colors.teal, displayPhrases, phrasesItems),
                    _buildCategoryCard(context, "Quizzes", Icons.quiz_outlined, Colors.amber, displayQuizzes, []),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.accentPurple, AppTheme.accentCyan],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppTheme.accentCyan.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Daily Streak 🔥", style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              Text("5 Days Active! Keep it up.", style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white.withOpacity(0.9))),
            ],
          ),
          const Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 60,
                height: 60,
                child: CircularProgressIndicator(
                  value: 0.75,
                  backgroundColor: Colors.white24,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  strokeWidth: 6,
                ),
              ),
              Text("75%", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildCategoryCard(BuildContext context, String title, IconData icon, Color accentColor, String itemSubtitle, List<VocabularyWord> categoryData) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            if (title == "Quizzes") {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const QuizScreen()));
            } else {
              final List<VocabularyWord> currentItems = categoryData.isNotEmpty
                  ? categoryData
                  : [VocabularyWord(id: "demo", originalWord: "No data loaded", translation: "Try hot restarting", category: title, pronunciationHint: "", exampleSentence: "")];

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Scaffold(
                    appBar: AppBar(title: Text("$title List"), backgroundColor: Colors.transparent, elevation: 0),
                    body: ListView.builder(
                      padding: const EdgeInsets.all(16.0),
                      itemCount: currentItems.length,
                      itemBuilder: (context, index) {
                        final item = currentItems[index];
                        return Card(
                          color: AppTheme.surfaceCard,
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          child: ListTile(
                            contentPadding: const EdgeInsets.all(16),
                            title: Text(item.originalWord, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 4),
                                Text(item.translation, style: TextStyle(color: accentColor, fontSize: 16)),
                                if (item.exampleSentence.isNotEmpty) ...[
                                  const SizedBox(height: 6),
                                  Text(item.exampleSentence, style: const TextStyle(color: Colors.grey, fontStyle: FontStyle.italic)),
                                ]
                              ],
                            ),
                            trailing: IconButton(
                              icon: Icon(Icons.volume_up, color: accentColor),
                              onPressed: () {
                                // flutter_tts implementation hook
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              );
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: accentColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(icon, color: accentColor, size: 28),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 18)),
                    const SizedBox(height: 4),
                    Text(itemSubtitle, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 13)),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}