import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const MathApp());
}

class MathApp extends StatelessWidget {
  const MathApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Math App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF7B61FF)),
        scaffoldBackgroundColor: const Color(0xFFF9F7FF),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
          backgroundColor: Color(0xFF6C63FF),
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          ),
        ),
      ),
      home: const MathShell(),
    );
  }
}

class MathShell extends StatefulWidget {
  const MathShell({super.key});

  @override
  State<MathShell> createState() => _MathShellState();
}

class _MathShellState extends State<MathShell> {
  int _selectedIndex = 0;

  final List<MathTopic> _topics = const [
    MathTopic(
      title: 'Suma',
      icon: Icons.add,
      color: Colors.green,
      description: 'Suma números para encontrar un total.',
      example: 'Ejemplo: 7 + 5 = 12',
    ),
    MathTopic(
      title: 'Resta',
      icon: Icons.remove,
      color: Colors.orange,
      description: 'Resta para conocer la diferencia.',
      example: 'Ejemplo: 15 - 6 = 9',
    ),
    MathTopic(
      title: 'Multiplicación',
      icon: Icons.close,
      color: Colors.blue,
      description: 'Multiplica para repetir grupos iguales.',
      example: 'Ejemplo: 4 × 3 = 12',
    ),
    MathTopic(
      title: 'División',
      icon: Icons.percent,
      color: Colors.red,
      description: 'Divide para repartir en partes iguales.',
      example: 'Ejemplo: 20 ÷ 4 = 5',
    ),
    MathTopic(
      title: 'Álgebra',
      icon: Icons.functions,
      color: Colors.purple,
      description: 'Resuelve ecuaciones con variables.',
      example: 'Ejemplo: x + 4 = 10, x = 6',
    ),
    MathTopic(
      title: 'Geometría',
      icon: Icons.square_foot,
      color: Colors.teal,
      description: 'Identifica formas, áreas y perímetros.',
      example: 'Ejemplo: Área de un rectángulo = base × altura',
    ),
  ];

  List<QuizQuestion> _buildQuestionsForTopic(String title) {
    switch (title) {
      case 'Suma':
        return List.generate(30, (index) {
          final a = (index % 20) + 1;
          final b = (index % 15) + 1;
          return QuizQuestion(
            question: '$a + $b = ?',
            options: [
              '${a + b - 1}',
              '${a + b}',
              '${a + b + 1}',
              '${a + b + 2}',
            ],
            answerIndex: 1,
          );
        });
      case 'Resta':
        return List.generate(30, (index) {
          final a = (index % 18) + 12;
          final b = (index % 10) + 2;
          final result = a - b;
          return QuizQuestion(
            question: '$a - $b = ?',
            options: [
              '${result - 2}',
              '${result - 1}',
              '$result',
              '${result + 1}',
            ],
            answerIndex: 2,
          );
        });
      case 'Multiplicación':
        return List.generate(30, (index) {
          final a = (index % 9) + 2;
          final b = (index % 8) + 2;
          final result = a * b;
          return QuizQuestion(
            question: '$a × $b = ?',
            options: [
              '${result - 2}',
              '${result - 1}',
              '$result',
              '${result + 1}',
            ],
            answerIndex: 2,
          );
        });
      case 'División':
        return List.generate(30, (index) {
          final divisor = (index % 9) + 1;
          final quotient = (index % 10) + 2;
          final dividend = divisor * quotient;
          return QuizQuestion(
            question: '$dividend ÷ $divisor = ?',
            options: [
              '${quotient - 1}',
              '$quotient',
              '${quotient + 1}',
              '${quotient + 2}',
            ],
            answerIndex: 1,
          );
        });
      case 'Álgebra':
        return List.generate(30, (index) {
          final a = (index % 7) + 2;
          final b = (index % 8) + 1;
          final result = a + b;
          return QuizQuestion(
            question: 'x + $a = $result',
            options: ['${b - 1}', '$b', '${b + 1}', '${b + 2}'],
            answerIndex: 1,
          );
        });
      case 'Geometría':
        return List.generate(30, (index) {
          final base = (index % 6) + 3;
          final altura = (index % 5) + 2;
          final area = base * altura;
          final perimetro = 2 * (base + altura);
          if (index.isEven) {
            return QuizQuestion(
              question:
                  '¿Cuál es el área de un rectángulo de $base cm por $altura cm?',
              options: ['${area - 2}', '$area', '${area + 2}', '${area + 4}'],
              answerIndex: 1,
            );
          }
          return QuizQuestion(
            question:
                '¿Cuál es el perímetro de un rectángulo de $base cm por $altura cm?',
            options: [
              '${perimetro - 2}',
              '$perimetro',
              '${perimetro + 2}',
              '${perimetro + 4}',
            ],
            answerIndex: 1,
          );
        });
      default:
        return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      HomePage(
        topics: _topics,
        onTopicSelected: (index) => setState(() => _selectedIndex = index),
      ),
      ..._topics.asMap().entries.map((entry) {
        final topic = entry.value;
        return TopicQuizPage(
          topic: topic,
          questions: _buildQuestionsForTopic(topic.title),
          onBackToHome: () => setState(() => _selectedIndex = 0),
        );
      }),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        backgroundColor: const Color(0xFFFCF9FF),
        indicatorColor: const Color(0xFFDCCBFF),
        onDestinationSelected: (value) =>
            setState(() => _selectedIndex = value),
        destinations: [
          const NavigationDestination(icon: Icon(Icons.home), label: 'Inicio'),
          ..._topics.map(
            (topic) => NavigationDestination(
              icon: Icon(topic.icon),
              label: topic.title,
            ),
          ),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.topics,
    required this.onTopicSelected,
  });

  final List<MathTopic> topics;
  final ValueChanged<int> onTopicSelected;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Matemáticas Creativas')),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF5EDFF), Color(0xFFFFF1F8)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF8B63FF), Color(0xFFFF5FA2)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(26),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.12),
                        blurRadius: 16,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Explora conceptos y practica cada área',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Cada sección incluye 30 preguntas con un tiempo de 60 segundos para responder.',
                        style: TextStyle(fontSize: 15, color: Colors.white70),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: GridView.builder(
                    itemCount: topics.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          childAspectRatio: 1.45,
                        ),
                    itemBuilder: (context, index) {
                      final topic = topics[index];
                      return Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () => onTopicSelected(index + 1),
                          borderRadius: BorderRadius.circular(22),
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  topic.color.withOpacity(0.96),
                                  topic.color.withOpacity(0.18),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.35),
                                width: 1.2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: topic.color.withOpacity(0.22),
                                  blurRadius: 12,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 6,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(topic.icon, size: 26, color: Colors.white),
                                const SizedBox(height: 4),
                                Text(
                                  topic.title,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  topic.description,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 9.5,
                                    color: Colors.white70,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  topic.example,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 9,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class TopicQuizPage extends StatefulWidget {
  const TopicQuizPage({
    super.key,
    required this.topic,
    required this.questions,
    required this.onBackToHome,
  });

  final MathTopic topic;
  final List<QuizQuestion> questions;
  final VoidCallback onBackToHome;

  @override
  State<TopicQuizPage> createState() => _TopicQuizPageState();
}

class _TopicQuizPageState extends State<TopicQuizPage> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  int _timeRemaining = 60;
  int? _selectedOption;
  bool _answered = false;
  bool _quizFinished = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    _timeRemaining = 60;
    _answered = false;
    _selectedOption = null;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      setState(() {
        if (_timeRemaining > 0) {
          _timeRemaining--;
        } else {
          timer.cancel();
          _answered = true;
          Future.delayed(const Duration(milliseconds: 700), () {
            if (mounted) _goToNextQuestion();
          });
        }
      });
    });
  }

  void _answerQuestion(int index) {
    if (_answered || _quizFinished) return;

    _timer?.cancel();
    setState(() {
      _selectedOption = index;
      _answered = true;
      final current = widget.questions[_currentQuestionIndex];
      if (index == current.answerIndex) {
        _score++;
      } else {
        _score--;
      }
    });

    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        _goToNextQuestion();
      }
    });
  }

  void _goToNextQuestion() {
    if (_currentQuestionIndex < widget.questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
      });
      _startTimer();
    } else {
      setState(() {
        _quizFinished = true;
      });
    }
  }

  void _restartQuiz() {
    setState(() {
      _currentQuestionIndex = 0;
      _score = 0;
      _quizFinished = false;
    });
    _startTimer();
  }

  @override
  Widget build(BuildContext context) {
    if (_quizFinished) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.topic.title)),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      widget.topic.icon,
                      size: 54,
                      color: widget.topic.color,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      '¡Práctica completada!',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Acertaste $_score de ${widget.questions.length} preguntas.',
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: _restartQuiz,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Reintentar'),
                    ),
                    const SizedBox(height: 10),
                    OutlinedButton.icon(
                      onPressed: widget.onBackToHome,
                      icon: const Icon(Icons.home),
                      label: const Text('Inicio'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    final currentQuestion = widget.questions[_currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.topic.title),
        backgroundColor: widget.topic.color,
        foregroundColor: Colors.white,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '$_timeRemaining s',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [widget.topic.color.withOpacity(0.16), Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Pregunta ${_currentQuestionIndex + 1} de ${widget.questions.length}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      'Aciertos: $_score',
                      style: TextStyle(
                        color: widget.topic.color,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  value: (_currentQuestionIndex + 1) / widget.questions.length,
                  backgroundColor: Colors.grey.shade200,
                  color: widget.topic.color,
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(8),
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.8),
                      width: 1.2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: widget.topic.color.withOpacity(0.14),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Text(
                    currentQuestion.question,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView.builder(
                    itemCount: currentQuestion.options.length,
                    itemBuilder: (context, index) {
                      final isCorrect = index == currentQuestion.answerIndex;
                      final isSelected = index == _selectedOption;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _answered
                                ? (isCorrect
                                      ? Colors.green.shade600
                                      : (isSelected
                                            ? Colors.red.shade600
                                            : widget.topic.color))
                                : widget.topic.color,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          onPressed: _answered
                              ? null
                              : () => _answerQuestion(index),
                          child: Text(currentQuestion.options[index]),
                        ),
                      );
                    },
                  ),
                ),
                if (_answered)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      _selectedOption == currentQuestion.answerIndex
                          ? '¡Correcto!'
                          : 'Respuesta correcta: ${currentQuestion.options[currentQuestion.answerIndex]}',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MathTopic {
  const MathTopic({
    required this.title,
    required this.icon,
    required this.color,
    required this.description,
    required this.example,
  });

  final String title;
  final IconData icon;
  final Color color;
  final String description;
  final String example;
}

class QuizQuestion {
  const QuizQuestion({
    required this.question,
    required this.options,
    required this.answerIndex,
  });

  final String question;
  final List<String> options;
  final int answerIndex;
}
