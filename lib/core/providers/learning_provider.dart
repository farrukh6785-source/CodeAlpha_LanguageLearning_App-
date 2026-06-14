import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/language_models.dart';

// 1. Define the LearningNotifier class to match the expected type
class LearningNotifier extends StateNotifier<List<VocabularyWord>> {
  LearningNotifier() : super(_initialWords);
}

// 2. Declare the provider precisely as a StateNotifierProvider
final learningProvider = StateNotifierProvider<LearningNotifier, List<VocabularyWord>>((ref) {
  return LearningNotifier();
});

// =========================================================================
// 📦 ALL REQUIRED DATA ARRAYS (20 Vocab, 25 Grammar, 50 Phrases)
// =========================================================================
final List<VocabularyWord> _initialWords = [
  // ==========================================
  // 📚 VOCABULARY (20 ITEMS)
  // ==========================================
  VocabularyWord(id: "v1", originalWord: "Hola", translation: "Hello", category: "Vocabulary", pronunciationHint: "/ˈo.la/", exampleSentence: "Hola, ¿cómo estás?"),
  VocabularyWord(id: "v2", originalWord: "Gracias", translation: "Thank you", category: "Vocabulary", pronunciationHint: "/ˈɡɾa.sjas/", exampleSentence: "Muchas gracias por la comida."),
  VocabularyWord(id: "v3", originalWord: "Por favor", translation: "Please", category: "Vocabulary", pronunciationHint: "/poɾ faˈβoɾ/", exampleSentence: "Un café, por favor."),
  VocabularyWord(id: "v4", originalWord: "Adiós", translation: "Goodbye", category: "Vocabulary", pronunciationHint: "/aˈðjos/", exampleSentence: "Adiós, nos vemos mañana."),
  VocabularyWord(id: "v5", originalWord: "Buenos días", translation: "Good morning", category: "Vocabulary", pronunciationHint: "/ˈbwenos ˈði.as/", exampleSentence: "Buenos días a todos."),
  VocabularyWord(id: "v6", originalWord: "Buenas noches", translation: "Good night", category: "Vocabulary", pronunciationHint: "/ˈbwenas ˈno.tʃes/", exampleSentence: "Buenas noches, que descanses."),
  VocabularyWord(id: "v7", originalWord: "Amigo", translation: "Friend", category: "Vocabulary", pronunciationHint: "/aˈmi.ɣo/", exampleSentence: "Él es mi mejor amigo."),
  VocabularyWord(id: "v8", originalWord: "Familia", translation: "Family", category: "Vocabulary", pronunciationHint: "/faˈmi.lja/", exampleSentence: "Amo mucho a mi familia."),
  VocabularyWord(id: "v9", originalWord: "Tiempo", translation: "Time / Weather", category: "Vocabulary", pronunciationHint: "/ˈtjem.po/", exampleSentence: "No tengo suficiente tiempo."),
  VocabularyWord(id: "v10", originalWord: "Casa", translation: "House", category: "Vocabulary", pronunciationHint: "/ˈka.sa/", exampleSentence: "Mi casa es tu casa."),
  VocabularyWord(id: "v11", originalWord: "Libro", translation: "Book", category: "Vocabulary", pronunciationHint: "/ˈli.βɾo/", exampleSentence: "Estoy leyendo un libro excelente."),
  VocabularyWord(id: "v12", originalWord: "Escuela", translation: "School", category: "Vocabulary", pronunciationHint: "/esˈkwe.la/", exampleSentence: "Los niños van a la escuela."),
  VocabularyWord(id: "v13", originalWord: "Agua", translation: "Water", category: "Vocabulary", pronunciationHint: "/ˈa.ɣwa/", exampleSentence: "Quiero un vaso de agua."),
  VocabularyWord(id: "v14", originalWord: "Comida", translation: "Food", category: "Vocabulary", pronunciationHint: "/koˈmi.ða/", exampleSentence: "La comida mexicana es deliciosa."),
  VocabularyWord(id: "v15", originalWord: "Perro", translation: "Dog", category: "Vocabulary", pronunciationHint: "/ˈpe.ro/", exampleSentence: "El perro corre en el parque."),
  VocabularyWord(id: "v16", originalWord: "Gato", translation: "Cat", category: "Vocabulary", pronunciationHint: "/ˈɡa.to/", exampleSentence: "El gato duerme en el sofá."),
  VocabularyWord(id: "v17", originalWord: "Trabajo", translation: "Work / Job", category: "Vocabulary", pronunciationHint: "/tɾaˈβa.xo/", exampleSentence: "Tengo mucho trabajo hoy."),
  VocabularyWord(id: "v18", originalWord: "Ciudad", translation: "City", category: "Vocabulary", pronunciationHint: "/θjuˈðað/", exampleSentence: "Madrid es una gran ciudad."),
  VocabularyWord(id: "v19", originalWord: "Dinero", translation: "Money", category: "Vocabulary", pronunciationHint: "/diˈne.ɾo/", exampleSentence: "No me gusta perder dinero."),
  VocabularyWord(id: "v20", originalWord: "Feliz", translation: "Happy", category: "Vocabulary", pronunciationHint: "/feˈliθ/", exampleSentence: "Hoy me siento muy feliz."),

  // ==========================================
  // 📝 GRAMMAR (25 ITEMS)
  // ==========================================
  ...List.generate(25, (index) => VocabularyWord(
    id: "g${index + 1}",
    originalWord: "Grammar Concept #${index + 1}: ${[
      "Ser vs Estar", "Gender of Nouns", "Plural Nouns", "Definite Articles", "Indefinite Articles",
      "Subject Pronouns", "Present Tense AR verbs", "Present Tense ER verbs", "Present Tense IR verbs", "Irregular Tener",
      "Irregular Ir", "Irregular Hacer", "Possessive Adjectives", "Demonstrative Adjectives", "Direct Object Pronouns",
      "Indirect Object Pronouns", "Reflexive Verbs", "Preterite Tense intro", "Imperfect Tense intro", "Por vs Para",
      "Adjective Placement", "Comparatives", "Superlatives", "Negative Expressions", "Imperative Commands"
    ][index]}",
    translation: "Core structure guide description parameter.",
    category: "Grammar",
    pronunciationHint: "Grammar Rules",
    exampleSentence: "Linguistic practice application sequence example.",
  )),

  // ==========================================
  // 💬 PHRASES (50 ITEMS)
  // ==========================================
  ...List.generate(50, (index) => VocabularyWord(
    id: "p${index + 1}",
    originalWord: [
      "¿Cómo estás?", "Mucho gusto", "Me llamo Juan", "¿De dónde eres?", "¿Qué hora es?",
      "No entiendo", "Hable más despacio", "¿Cuánto cuesta?", "Buen provecho", "Lo siento",
      "No pasa nada", "¡Claro que sí!", "Hasta luego", "Hasta mañana", "Tengo hambre",
      "Tengo sed", "Estoy cansado", "Me gusta esto", "No me gusta", "¡Qué lástima!",
      "¡Buen viaje!", "Feliz cumpleaños", "De nada", "¡Ayuda!", "Disculpe",
      "¿Dónde está el baño?", "Estoy perdido", "Salud", "¡Felicidades!", "Te quiero",
      "¿Qué pasa?", "No sé", "¡Perfecto!", "Poco a poco", "Por supuesto",
      "Espera un momento", "¡Qué guay!", "No te preocupes", "Tiene sentido", "Es verdad",
      "¡Vaya!", "Me da igual", "Pásalo bien", "Nos vemos", "¡Buena suerte!",
      "Hace frío", "Hace calor", "¡Date prisa!", "Bienvenido", "Creo que sí"
    ][index],
    translation: "Functional everyday translation conversational phrase module.",
    category: "Phrases",
    pronunciationHint: "Phrase structure",
    exampleSentence: "Dialog context speech item structure.",
  )),
];

// ==========================================
// ❓ QUIZZES PROVIDER (60 REAL APP PRACTICE ITEMS)
// ==========================================
class QuizQuestion {
  final String id;
  final String question;
  final List<String> options;
  final String correctAnswer;

  QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctAnswer,
  });
}

final quizProvider = Provider<List<QuizQuestion>>((ref) {
  return [
    // --- Conversational & Basic Q&A (1-15) ---
    QuizQuestion(
      id: "q1",
      question: "What is your name? -> Answer: _________.",
      options: ["Farrukh", "Book", "Blue", "Apple"],
      correctAnswer: "Farrukh",
    ),
    QuizQuestion(
      id: "q2",
      question: "How are you? -> Answer: _________.",
      options: ["I am fine, thank you.", "Yesterday.", "Green.", "Goodnight."],
      correctAnswer: "I am fine, thank you.",
    ),
    QuizQuestion(
      id: "q3",
      question: "Where are you from? -> Answer: _________.",
      options: ["Pakistan", "Tomorrow", "Run", "Yellow"],
      correctAnswer: "Pakistan",
    ),
    QuizQuestion(
      id: "q4",
      question: "How old are you? -> Answer: _________.",
      options: ["I am 22 years old.", "Yes.", "Very well.", "Goodbye."],
      correctAnswer: "I am 22 years old.",
    ),
    QuizQuestion(
      id: "q5",
      question: "What is your profession? -> Answer: _________.",
      options: ["Software Developer", "Red", "Laptop", "Coffee"],
      correctAnswer: "Software Developer",
    ),
    QuizQuestion(
      id: "q6",
      question: "Nice to meet you. -> Answer: _________.",
      options: ["Nice to meet you too.", "No problem.", "Thank you.", "Excuse me."],
      correctAnswer: "Nice to meet you too.",
    ),
    QuizQuestion(
      id: "q7",
      question: "Do you understand? -> Answer: _________.",
      options: ["Yes, I understand.", "Welcome.", "Please.", "Sorry."],
      correctAnswer: "Yes, I understand.",
    ),
    QuizQuestion(
      id: "q8",
      question: "Can you help me? -> Answer: _________.",
      options: ["Yes, of course.", "No, thank you.", "Goodbye.", "Hello."],
      correctAnswer: "Yes, of course.",
    ),
    QuizQuestion(
      id: "q9",
      question: "What is the time? -> Answer: _________.",
      options: ["It is 3 o'clock.", "It is a book.", "I am happy.", "No, it isn't."],
      correctAnswer: "It is 3 o'clock.",
    ),
    QuizQuestion(
      id: "q10",
      question: "Where is the library? -> Answer: _________.",
      options: ["It is down the street.", "It is a cat.", "Yes, please.", "No, it is not."],
      correctAnswer: "It is down the street.",
    ),
    QuizQuestion(
      id: "q11",
      question: "What do you like to eat? -> Answer: _________.",
      options: ["I like pizza.", "I like running.", "I am tired.", "Tomorrow morning."],
      correctAnswer: "I like pizza.",
    ),
    QuizQuestion(
      id: "q12",
      question: "Is this your laptop? -> Answer: _________.",
      options: ["Yes, it is mine.", "No, I am not.", "It is hot.", "Very good."],
      correctAnswer: "Yes, it is mine.",
    ),
    QuizQuestion(
      id: "q13",
      question: "Thank you for your help. -> Answer: _________.",
      options: ["You are welcome.", "Please.", "Sorry.", "Hello."],
      correctAnswer: "You are welcome.",
    ),
    QuizQuestion(
      id: "q14",
      question: "What are you doing? -> Answer: _________.",
      options: ["I am studying.", "I am from Multan.", "Yes, I do.", "No, thank you."],
      correctAnswer: "I am studying.",
    ),
    QuizQuestion(
      id: "q15",
      question: "Have a nice day! -> Answer: _________.",
      options: ["Thank you, you too!", "Welcome.", "Excuse me.", "Yes."],
      correctAnswer: "Thank you, you too!",
    ),

    // --- Core Vocabulary & Translation (16-35) ---
    QuizQuestion(
      id: "q16",
      question: "What is the translation of the word 'Bonjour'?",
      options: ["Hello", "Goodbye", "Thank you", "Please"],
      correctAnswer: "Hello",
    ),
    QuizQuestion(
      id: "q17",
      question: "Select the correct translation for 'Thank you very much'.",
      options: ["Merci beaucoup", "S'il vous plaît", "De rien", "Au revoir"],
      correctAnswer: "Merci beaucoup",
    ),
    QuizQuestion(
      id: "q18",
      question: "What does 'Amigo' mean in English?",
      options: ["Friend", "Brother", "Father", "Teacher"],
      correctAnswer: "Friend",
    ),
    QuizQuestion(
      id: "q19",
      question: "Which word means 'Water'?",
      options: ["Agua", "Fuego", "Tierra", "Aire"],
      correctAnswer: "Agua",
    ),
    QuizQuestion(
      id: "q20",
      question: "What is the English word for 'Libro'?",
      options: ["Book", "Pen", "Paper", "Desk"],
      correctAnswer: "Book",
    ),
    QuizQuestion(
      id: "q21",
      question: "Translate 'The cat is sleeping'.",
      options: ["El gato está durmiendo", "El perro está corriendo", "El gato está comiendo", "El pájaro está volando"],
      correctAnswer: "El gato está durmiendo",
    ),
    QuizQuestion(
      id: "q22",
      question: "What is the opposite of 'Big'?",
      options: ["Small", "Tall", "Heavy", "Wide"],
      correctAnswer: "Small",
    ),
    QuizQuestion(
      id: "q23",
      question: "Identify the translation for 'Good morning'.",
      options: ["Buenos días", "Buenas noches", "Buenas tardes", "Hola"],
      correctAnswer: "Buenos días",
    ),
    QuizQuestion(
      id: "q24",
      question: "What does the word 'Gato' refer to?",
      options: ["Cat", "Dog", "Horse", "Bird"],
      correctAnswer: "Cat",
    ),
    QuizQuestion(
      id: "q25",
      question: "What is the meaning of 'Manzana'?",
      options: ["Apple", "Banana", "Orange", "Grape"],
      correctAnswer: "Apple",
    ),
    QuizQuestion(
      id: "q26",
      question: "Translate the word 'Family'.",
      options: ["Familia", "Amigos", "Trabajo", "Escuela"],
      correctAnswer: "Familia",
    ),
    QuizQuestion(
      id: "q27",
      question: "What is the English equivalent of 'Gracias'?",
      options: ["Thank you", "Please", "You are welcome", "Sorry"],
      correctAnswer: "Thank you",
    ),
    QuizQuestion(
      id: "q28",
      question: "Choose the correct word for 'School'.",
      options: ["Escuela", "Hospital", "Mercado", "Parque"],
      correctAnswer: "Escuela",
    ),
    QuizQuestion(
      id: "q29",
      question: "What does 'Perro' mean?",
      options: ["Dog", "Cat", "Rabbit", "Mouse"],
      correctAnswer: "Dog",
    ),
    QuizQuestion(
      id: "q30",
      question: "Translate 'Please' into Spanish.",
      options: ["Por favor", "De nada", "Lo siento", "Hola"],
      correctAnswer: "Por favor",
    ),
    QuizQuestion(
      id: "q31",
      question: "What is the word for the color 'Red'?",
      options: ["Rojo", "Azul", "Verde", "Amarillo"],
      correctAnswer: "Rojo",
    ),
    QuizQuestion(
      id: "q32",
      question: "What is the word for the color 'Blue'?",
      options: ["Azul", "Blanco", "Negro", "Gris"],
      correctAnswer: "Azul",
    ),
    QuizQuestion(
      id: "q33",
      question: "What is the meaning of 'Leche'?",
      options: ["Milk", "Water", "Juice", "Tea"],
      correctAnswer: "Milk",
    ),
    QuizQuestion(
      id: "q34",
      question: "Translate the action 'To Eat'.",
      options: ["Comer", "Beber", "Dormir", "Hablar"],
      correctAnswer: "Comer",
    ),
    QuizQuestion(
      id: "q35",
      question: "What is the English word for 'Casa'?",
      options: ["House", "Car", "Street", "City"],
      correctAnswer: "House",
    ),

    // --- Grammar, Syntax & Fill-in-the-Blank (36-60) ---
    QuizQuestion(
      id: "q36",
      question: "She ________ to the learning center every Friday.",
      options: ["goes", "go", "going", "gone"],
      correctAnswer: "goes",
    ),
    QuizQuestion(
      id: "q37",
      question: "They ________ studying Dart and Flutter syntax together.",
      options: ["are", "is", "am", "be"],
      correctAnswer: "are",
    ),
    QuizQuestion(
      id: "q38",
      question: "Choose the correct past tense form: 'Yesterday, I ________ a letter.'",
      options: ["wrote", "write", "written", "writing"],
      correctAnswer: "wrote",
    ),
    QuizQuestion(
      id: "q39",
      question: "He ________ finished his mobile app project yet.",
      options: ["has not", "have not", "is not", "do not"],
      correctAnswer: "has not",
    ),
    QuizQuestion(
      id: "q40",
      question: "We have been learning a new language ________ three months.",
      options: ["for", "since", "during", "while"],
      correctAnswer: "for",
    ),
    QuizQuestion(
      id: "q41",
      question: "Identify the plural form of the word 'Child'.",
      options: ["Children", "Childs", "Childrens", "Childes"],
      correctAnswer: "Children",
    ),
    QuizQuestion(
      id: "q42",
      question: "This is the book ________ I told you about.",
      options: ["that", "who", "whom", "where"],
      correctAnswer: "that",
    ),
    QuizQuestion(
      id: "q43",
      question: "If it rains tomorrow, we ________ stay at home.",
      options: ["will", "would", "had", "did"],
      correctAnswer: "will",
    ),
    QuizQuestion(
      id: "q44",
      question: "She is the ________ intelligent student in the class.",
      options: ["most", "more", "much", "very"],
      correctAnswer: "most",
    ),
    QuizQuestion(
      id: "q45",
      question: "I am looking forward to ________ you next week.",
      options: ["seeing", "see", "saw", "seen"],
      correctAnswer: "seeing",
    ),
    QuizQuestion(
      id: "q46",
      question: "Choose the correct pronoun: 'This phone belongs to her. It is ________.'",
      options: ["hers", "her", "she", "herself"],
      correctAnswer: "hers",
    ),
    QuizQuestion(
      id: "q47",
      question: "He speaks English ________ than his brother.",
      options: ["better", "good", "best", "more good"],
      correctAnswer: "better",
    ),
    QuizQuestion(
      id: "q48",
      question: "By this time next year, I ________ my language course.",
      options: ["will have completed", "completed", "will complete", "am completing"],
      correctAnswer: "will have completed",
    ),
    QuizQuestion(
      id: "q49",
      question: "The book is sitting ________ the study table.",
      options: ["on", "in", "at", "under"],
      correctAnswer: "on",
    ),
    QuizQuestion(
      id: "q50",
      question: "She doesn't like coffee, ________ she?",
      options: ["does", "doesn't", "is", "isn't"],
      correctAnswer: "does",
    ),
    QuizQuestion(
      id: "q51",
      question: "I would travel more if I ________ more free time.",
      options: ["had", "have", "will have", "would have"],
      correctAnswer: "had",
    ),
    QuizQuestion(
      id: "q52",
      question: "They have lived in this city ________ 2022.",
      options: ["since", "for", "from", "until"],
      correctAnswer: "since",
    ),
    QuizQuestion(
      id: "q53",
      question: "He ran fast, ________ he missed the train.",
      options: ["but", "so", "because", "although"],
      correctAnswer: "but",
    ),
    QuizQuestion(
      id: "q54",
      question: "Could you tell me where ________?",
      options: ["the station is", "is the station", "station is", "does the station be"],
      correctAnswer: "the station is",
    ),
    QuizQuestion(
      id: "q55",
      question: "You ________ smoke inside the educational campus.",
      options: ["must not", "do not have to", "need not", "cannot to"],
      correctAnswer: "must not",
    ),
    QuizQuestion(
      id: "q56",
      question: "The cake was decorated ________ my mother.",
      options: ["by", "with", "from", "for"],
      correctAnswer: "by",
    ),
    QuizQuestion(
      id: "q57",
      question: "I am not used to ________ up early in the morning.",
      options: ["waking", "wake", "woke", "woken"],
      correctAnswer: "waking",
    ),
    QuizQuestion(
      id: "q58",
      question: "Neither the teacher nor the students ________ present yesterday.",
      options: ["were", "was", "are", "is"],
      correctAnswer: "were",
    ),
    QuizQuestion(
      id: "q59",
      question: "That language exam was ________ more difficult than expected.",
      options: ["much", "more", "very", "too much"],
      correctAnswer: "much",
    ),
    QuizQuestion(
      id: "q60",
      question: "I will call you as soon as I ________ at the airport.",
      options: ["arrive", "will arrive", "arrived", "arriving"],
      correctAnswer: "arrive",
    ),
  ];
});