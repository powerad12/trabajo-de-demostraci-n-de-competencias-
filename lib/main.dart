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
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: NavigationBar(
            selectedIndex: _selectedIndex,
            backgroundColor: const Color(0xFFFCF9FF),
            indicatorColor: const Color(0xFF8B63FF),
            labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
            shadowColor: Colors.black.withOpacity(0.12),
            elevation: 8,
            onDestinationSelected: (value) =>
                setState(() => _selectedIndex = value),
            destinations: [
              const NavigationDestination(
                icon: Icon(Icons.home),
                label: 'Inicio',
              ),
              ..._topics.map(
                (topic) => NavigationDestination(
                  icon: Icon(topic.icon),
                  label: topic.title,
                ),
              ),
            ],
          ),
        ),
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
      appBar: AppBar(
        title: const Text('Math Quest'),
        centerTitle: false,
        elevation: 0,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF8B63FF), Color(0xFFFF5FA2)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFDF7FF), Color(0xFFFFF0F8), Color(0xFFF5EEFF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
            child: ListView(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF8B63FF), Color(0xFFFF5FA2)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(32),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.16),
                        blurRadius: 20,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: const Icon(
                              Icons.rocket_launch,
                              color: Colors.white,
                              size: 28,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  'Reto diario',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white70,
                                    letterSpacing: 1.2,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  'Entrena tu mente con estilo',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        'Elige un tema, resuelve 30 preguntas y compite contra el tiempo con una puntuación dinámica.',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white70,
                          height: 1.45,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: const [
                          _MiniChip(label: '30 preguntas'),
                          _MiniChip(label: '60 s por reto'),
                          _MiniChip(label: '+1 / -1 puntos'),
                        ],
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () => onTopicSelected(1),
                          icon: const Icon(Icons.play_arrow_rounded),
                          label: const Text('Comenzar ahora'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: const Color(0xFF8B63FF),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: const [
                    Expanded(
                      child: _MetricBadge(
                        icon: Icons.quiz,
                        label: '30 preguntas',
                        value: 'por tema',
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: _MetricBadge(
                        icon: Icons.timer_outlined,
                        label: '60 segundos',
                        value: 'por turno',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Text(
                  'Explora por categoría',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF5B4C80),
                  ),
                ),
                const SizedBox(height: 10),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: topics.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.92,
                  ),
                  itemBuilder: (context, index) {
                    final topic = topics[index];
                    return Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => onTopicSelected(index + 1),
                        borderRadius: BorderRadius.circular(24),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 140),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                topic.color.withOpacity(0.96),
                                topic.color.withOpacity(0.16),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.32),
                              width: 1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.13),
                                blurRadius: 14,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.22),
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: Icon(
                                      topic.icon,
                                      size: 21,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const Spacer(),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.22),
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    child: const Text(
                                      'GO',
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Text(
                                topic.title,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                topic.description,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 10.8,
                                  color: Colors.white70,
                                  height: 1.3,
                                ),
                              ),
                              const Spacer(),
                              Row(
                                children: const [
                                  Text(
                                    'Entrar',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(width: 4),
                                  Icon(
                                    Icons.arrow_forward_ios,
                                    size: 12,
                                    color: Colors.white,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MetricBadge extends StatelessWidget {
  const _MetricBadge({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFF2E7FF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: const Color(0xFF8B63FF), size: 20),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF5B4C80),
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF8B63FF),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniChip extends StatelessWidget {
  const _MiniChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 11.5,
          color: Colors.white,
          fontWeight: FontWeight.w600,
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
                    gradient: LinearGradient(
                      colors: [
                        widget.topic.color.withOpacity(0.16),
                        Colors.white,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: widget.topic.color.withOpacity(0.35),
                      width: 1.2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: widget.topic.color.withOpacity(0.16),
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
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            minimumSize: const Size(double.infinity, 52),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                            elevation: _answered ? 2 : 4,
                          ),
                          onPressed: _answered
                              ? null
                              : () => _answerQuestion(index),
                          child: Text(
                            currentQuestion.options[index],
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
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
