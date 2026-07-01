import 'dart:async';
import 'package:flutter/material.dart';

typedef QuizSummaryCallback = void Function(int score, int correct, int total);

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
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Color(0xFF3F2C64)),
        ),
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
  int _difficulty = 1;
  int _streak = 3;
  int _bestScore = 0;
  int _completedQuizzes = 0;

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

  List<QuizQuestion> _buildQuestionsForTopic(String title, int difficulty) {
    switch (title) {
      case 'Suma':
        return List.generate(30, (index) {
          if (difficulty >= 2) {
            final a = (index % 25) + 40;
            final b = (index % 18) + 27;
            final c = (index % 14) + 13;
            final result = a + b + c;
            return QuizQuestion(
              question: '$a + $b + $c = ?',
              options: [
                '${result - 4}',
                '${result - 2}',
                '$result',
                '${result + 3}',
              ],
              answerIndex: 2,
              hint: 'Suma los tres números paso a paso para evitar errores.',
            );
          }
          if (difficulty == 1) {
            final a = (index % 35) + 18;
            final b = (index % 24) + 12;
            final result = a + b;
            return QuizQuestion(
              question: '$a + $b = ?',
              options: [
                '${result - 3}',
                '${result - 1}',
                '$result',
                '${result + 2}',
              ],
              answerIndex: 2,
              hint: 'Agrupa y suma con cuidado los valores mayores.',
            );
          }
          final a = (index % 15) + 8;
          final b = (index % 12) + 5;
          final result = a + b;
          return QuizQuestion(
            question: '$a + $b = ?',
            options: [
              '${result - 2}',
              '$result',
              '${result + 1}',
              '${result + 3}',
            ],
            answerIndex: 1,
            hint: 'Suma los dos números para encontrar el total.',
          );
        });
      case 'Resta':
        return List.generate(30, (index) {
          if (difficulty >= 2) {
            final a = (index % 40) + 120;
            final b = (index % 18) + 25;
            final c = (index % 12) + 7;
            final result = a - b - c;
            return QuizQuestion(
              question: '$a - $b - $c = ?',
              options: [
                '${result - 4}',
                '${result - 2}',
                '$result',
                '${result + 3}',
              ],
              answerIndex: 2,
              hint: 'Resta dos veces de manera ordenada.',
            );
          }
          final a = (index % 60) + 50;
          final b = (index % 24) + 16;
          final result = a - b;
          return QuizQuestion(
            question: '$a - $b = ?',
            options: [
              '${result - 3}',
              '${result - 1}',
              '$result',
              '${result + 2}',
            ],
            answerIndex: 2,
            hint:
                'Piensa en cuánta cantidad queda después de quitar el segundo número.',
          );
        });
      case 'Multiplicación':
        return List.generate(30, (index) {
          if (difficulty >= 2) {
            final a = (index % 8) + 12;
            final b = (index % 7) + 11;
            final result = a * b;
            return QuizQuestion(
              question: '$a × $b = ?',
              options: [
                '${result - 9}',
                '${result - 3}',
                '$result',
                '${result + 7}',
              ],
              answerIndex: 2,
              hint: 'Multiplica usando descomposición o algoritmo estándar.',
            );
          }
          final a = (index % 12) + 8;
          final b = (index % 9) + 6;
          final result = a * b;
          return QuizQuestion(
            question: '$a × $b = ?',
            options: [
              '${result - 5}',
              '${result - 2}',
              '$result',
              '${result + 4}',
            ],
            answerIndex: 2,
            hint:
                'Multiplica el primer número por el segundo para repetir grupos.',
          );
        });
      case 'División':
        return List.generate(30, (index) {
          if (difficulty >= 2) {
            final divisor = (index % 8) + 7;
            final quotient = (index % 14) + 12;
            final dividend = divisor * quotient;
            return QuizQuestion(
              question: '$dividend ÷ $divisor = ?',
              options: [
                '${quotient - 2}',
                '$quotient',
                '${quotient + 2}',
                '${quotient + 4}',
              ],
              answerIndex: 1,
              hint:
                  'Busca el número que, al multiplicarlo por el divisor, da el dividendo.',
            );
          }
          final divisor = (index % 7) + 4;
          final quotient = (index % 10) + 7;
          final dividend = divisor * quotient;
          return QuizQuestion(
            question: '$dividend ÷ $divisor = ?',
            options: [
              '${quotient - 1}',
              '$quotient',
              '${quotient + 1}',
              '${quotient + 3}',
            ],
            answerIndex: 1,
            hint:
                'Reconoce el cociente que al multiplicarse por el divisor reproduce el dividendo.',
          );
        });
      case 'Álgebra':
        return List.generate(30, (index) {
          if (difficulty >= 2) {
            final coefficient = (index % 3) + 3;
            final constant = (index % 7) + 8;
            final result = coefficient * ((index % 6) + 5) + constant;
            final x = ((index % 6) + 5);
            return QuizQuestion(
              question: '${coefficient}x + $constant = $result',
              options: ['${x - 1}', '$x', '${x + 1}', '${x + 2}'],
              answerIndex: 1,
              hint:
                  'Despeja la incógnita restando la constante y dividiendo después.',
            );
          }
          final a = (index % 7) + 3;
          final b = (index % 6) + 4;
          final result = a + b;
          return QuizQuestion(
            question: 'x + $a = $result',
            options: ['${b - 2}', '$b', '${b + 1}', '${b + 3}'],
            answerIndex: 1,
            hint:
                'Despeja la incógnita restando el número conocido al resultado.',
          );
        });
      case 'Geometría':
        return List.generate(30, (index) {
          if (difficulty >= 2) {
            final base = (index % 7) + 8;
            final altura = (index % 6) + 6;
            final area = (base * altura) ~/ 2;
            return QuizQuestion(
              question:
                  '¿Cuál es el área de un triángulo de base $base cm y altura $altura cm?',
              options: ['${area - 4}', '${area - 2}', '$area', '${area + 3}'],
              answerIndex: 2,
              hint:
                  'Recuerda que el área del triángulo es base por altura dividido entre dos.',
            );
          }
          final base = (index % 9) + 5;
          final altura = (index % 6) + 4;
          final area = base * altura;
          final perimetro = 2 * (base + altura);
          if (index.isEven) {
            return QuizQuestion(
              question:
                  '¿Cuál es el área de un rectángulo de $base cm por $altura cm?',
              options: ['${area - 3}', '$area', '${area + 2}', '${area + 5}'],
              answerIndex: 1,
              hint:
                  'Recuerda que el área se calcula multiplicando base por altura.',
            );
          }
          return QuizQuestion(
            question:
                '¿Cuál es el perímetro de un rectángulo de $base cm por $altura cm?',
            options: [
              '${perimetro - 4}',
              '$perimetro',
              '${perimetro + 3}',
              '${perimetro + 6}',
            ],
            answerIndex: 1,
            hint:
                'Suma todos los lados del rectángulo para hallar el perímetro.',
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
        streak: _streak,
        bestScore: _bestScore,
        completedQuizzes: _completedQuizzes,
        difficulty: _difficulty,
        onDifficultyChanged: (value) => setState(() => _difficulty = value),
        onTopicSelected: (index) => setState(() => _selectedIndex = index),
      ),
      ..._topics.asMap().entries.map((entry) {
        final topic = entry.value;
        return TopicQuizPage(
          topic: topic,
          questions: _buildQuestionsForTopic(topic.title, _difficulty),
          difficulty: _difficulty,
          onCompleted: (score, correct, total) {
            setState(() {
              if (score > _bestScore) {
                _bestScore = score;
              }
              _completedQuizzes++;
              if (score >= 0) {
                _streak++;
              }
            });
          },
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

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    required this.topics,
    required this.streak,
    required this.bestScore,
    required this.completedQuizzes,
    required this.difficulty,
    required this.onDifficultyChanged,
    required this.onTopicSelected,
  });

  final List<MathTopic> topics;
  final int streak;
  final int bestScore;
  final int completedQuizzes;
  final int difficulty;
  final ValueChanged<int> onDifficultyChanged;
  final ValueChanged<int> onTopicSelected;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> _difficultyLabels = ['Fácil', 'Normal', 'Difícil'];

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
                Stack(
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
                              onPressed: () => widget.onTopicSelected(1),
                              icon: const Icon(Icons.play_arrow_rounded),
                              label: const Text('Comenzar ahora'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: const Color(0xFF8B63FF),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      right: 10,
                      top: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.16),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: const Text(
                          'LIVE',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: _MetricBadge(
                        icon: Icons.local_fire_department,
                        label: 'Racha',
                        value: '${widget.streak} días',
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _MetricBadge(
                        icon: Icons.timer_outlined,
                        label: 'Mejor',
                        value: '${widget.bestScore} pts',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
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
                      const Icon(
                        Icons.tune,
                        color: Color(0xFF8B63FF),
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        'Dificultad',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF5B4C80),
                        ),
                      ),
                      const Spacer(),
                      DropdownButton<int>(
                        value: widget.difficulty,
                        underline: const SizedBox(),
                        items: List.generate(3, (index) {
                          return DropdownMenuItem<int>(
                            value: index,
                            child: Text(_difficultyLabels[index]),
                          );
                        }),
                        onChanged: (value) {
                          if (value != null) {
                            widget.onDifficultyChanged(value);
                          }
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Container(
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
                      const Icon(
                        Icons.emoji_events,
                        color: Color(0xFF8B63FF),
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'Retos completados: ${widget.completedQuizzes}',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF5B4C80),
                        ),
                      ),
                    ],
                  ),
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
                  itemCount: widget.topics.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.92,
                  ),
                  itemBuilder: (context, index) {
                    final topic = widget.topics[index];
                    return Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => widget.onTopicSelected(index + 1),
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
    required this.difficulty,
    required this.onCompleted,
    required this.onBackToHome,
  });

  final MathTopic topic;
  final List<QuizQuestion> questions;
  final int difficulty;
  final QuizSummaryCallback onCompleted;
  final VoidCallback onBackToHome;

  @override
  State<TopicQuizPage> createState() => _TopicQuizPageState();
}

class _TopicQuizPageState extends State<TopicQuizPage> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  int _correctAnswers = 0;
  int _timeRemaining = 60;
  bool _showHint = false;
  bool _completionReported = false;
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
    _timeRemaining = widget.difficulty == 2
        ? 50
        : (widget.difficulty == 0 ? 65 : 60);
    _answered = false;
    _selectedOption = null;
    _showHint = false;
    _completionReported = false;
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
        _correctAnswers++;
      } else {
        _score--;
      }
    });

    Future.delayed(const Duration(milliseconds: 900), () {
      if (mounted) {
        _goToNextQuestion();
      }
    });
  }

  void _useHint() {
    if (_answered || _showHint || _quizFinished) return;
    setState(() => _showHint = true);
  }

  void _skipQuestion() {
    if (_answered || _quizFinished) return;
    _timer?.cancel();
    setState(() {
      _answered = true;
      _selectedOption = -1;
      if (_score > 0) {
        _score--;
      }
    });
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) _goToNextQuestion();
    });
  }

  void _goToNextQuestion() {
    if (_currentQuestionIndex < widget.questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
      });
      _startTimer();
    } else {
      if (!_completionReported) {
        _completionReported = true;
        widget.onCompleted(_score, _correctAnswers, widget.questions.length);
      }
      setState(() {
        _quizFinished = true;
      });
    }
  }

  void _restartQuiz() {
    setState(() {
      _currentQuestionIndex = 0;
      _score = 0;
      _correctAnswers = 0;
      _quizFinished = false;
      _showHint = false;
      _completionReported = false;
    });
    _startTimer();
  }

  @override
  Widget build(BuildContext context) {
    if (_quizFinished) {
      final percentage = widget.questions.isEmpty
          ? 0
          : ((_correctAnswers / widget.questions.length) * 100).round();

      return Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [widget.topic.color.withOpacity(0.16), Colors.white],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        widget.topic.color.withOpacity(0.95),
                        Colors.white,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: widget.topic.color.withOpacity(0.22),
                        blurRadius: 18,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.22),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Icon(
                          widget.topic.icon,
                          size: 56,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        '¡Práctica completada!',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Acertaste $_correctAnswers de ${widget.questions.length} preguntas.',
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white70,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: _ResultStat(
                              label: 'Puntaje',
                              value: '$_score',
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _ResultStat(
                              label: 'Precisión',
                              value: '$percentage%',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: _restartQuiz,
                          icon: const Icon(Icons.refresh),
                          label: const Text('Reintentar'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: widget.topic.color,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      OutlinedButton.icon(
                        onPressed: widget.onBackToHome,
                        icon: const Icon(Icons.home),
                        label: const Text('Inicio'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.white,
                          side: const BorderSide(color: Colors.white70),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    final currentQuestion = widget.questions[_currentQuestionIndex];
    final progress = (_currentQuestionIndex + 1) / widget.questions.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.topic.title),
        backgroundColor: widget.topic.color,
        foregroundColor: Colors.white,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [widget.topic.color, widget.topic.color.withOpacity(0.7)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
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
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: widget.topic.color.withOpacity(0.12),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Pregunta ${_currentQuestionIndex + 1} de ${widget.questions.length}',
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF5B4C80),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Puntaje: $_score',
                              style: TextStyle(
                                color: widget.topic.color,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: widget.topic.color.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          '$_timeRemaining s',
                          style: TextStyle(
                            color: widget.topic.color,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.grey.shade200,
                    color: widget.topic.color,
                    minHeight: 8,
                  ),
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
                      color: Color(0xFF3F2C64),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _showHint || _answered ? null : _useHint,
                        icon: const Icon(Icons.lightbulb_outline),
                        label: const Text('Pista'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: widget.topic.color,
                          side: BorderSide(
                            color: widget.topic.color.withOpacity(0.4),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _answered || _quizFinished
                            ? null
                            : _skipQuestion,
                        icon: const Icon(Icons.skip_next_outlined),
                        label: const Text('Saltar'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: widget.topic.color,
                          side: BorderSide(
                            color: widget.topic.color.withOpacity(0.4),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                if (_showHint && !_answered)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: widget.topic.color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: widget.topic.color.withOpacity(0.2),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.tips_and_updates,
                            color: widget.topic.color,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              currentQuestion.hint,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 12),
                Expanded(
                  child: ListView.builder(
                    itemCount: currentQuestion.options.length,
                    itemBuilder: (context, index) {
                      final isCorrect = index == currentQuestion.answerIndex;
                      final isSelected = index == _selectedOption;
                      final buttonColor = _answered
                          ? (isCorrect
                                ? Colors.green.shade600
                                : (isSelected
                                      ? Colors.red.shade600
                                      : widget.topic.color))
                          : widget.topic.color;

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Material(
                          color: buttonColor,
                          borderRadius: BorderRadius.circular(18),
                          elevation: _answered ? 2 : 4,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(18),
                            onTap: _answered
                                ? null
                                : () => _answerQuestion(index),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: 15,
                                horizontal: 16,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Text(
                                currentQuestion.options[index],
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                if (_answered)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          _selectedOption == currentQuestion.answerIndex
                              ? Icons.check_circle
                              : Icons.lightbulb,
                          color: _selectedOption == currentQuestion.answerIndex
                              ? Colors.green
                              : Colors.orange,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _selectedOption == currentQuestion.answerIndex
                                ? '¡Correcto!'
                                : 'Respuesta correcta: ${currentQuestion.options[currentQuestion.answerIndex]}',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF5B4C80),
                            ),
                          ),
                        ),
                      ],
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

class _ResultStat extends StatelessWidget {
  const _ResultStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.24),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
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
    required this.hint,
  });

  final String question;
  final List<String> options;
  final int answerIndex;
  final String hint;
}
