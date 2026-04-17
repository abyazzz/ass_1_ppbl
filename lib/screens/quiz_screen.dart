import 'dart:async';

import 'package:ass_1_libary_toast/models/question.dart';
import 'package:ass_1_libary_toast/screens/result_screen.dart';
import 'package:ass_1_libary_toast/services/toast_service.dart';
import 'package:ass_1_libary_toast/widgets/option_button.dart';
import 'package:flutter/material.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final List<Question> _questions = const <Question>[
    Question(
      text:
          'Widget mana yang paling umum dipakai untuk membuat daftar yang bisa di-scroll di Flutter?',
      options: <String>['Column', 'ListView', 'Stack', 'Row'],
      correctIndex: 1,
    ),
    Question(
      text: 'Perintah apa yang digunakan untuk membuat proyek Flutter baru?',
      options: <String>[
        'flutter start',
        'flutter make app',
        'flutter create',
        'dart new flutter',
      ],
      correctIndex: 2,
    ),
    Question(
      text: 'Method mana yang digunakan untuk memperbarui UI StatefulWidget?',
      options: <String>['refresh()', 'rebuild()', 'setState()', 'buildNow()'],
      correctIndex: 2,
    ),
    Question(
      text: 'File mana yang menjadi titik masuk utama aplikasi Flutter?',
      options: <String>[
        'index.dart',
        'app.dart',
        'lib/main.dart',
        'start.dart',
      ],
      correctIndex: 2,
    ),
    Question(
      text: 'Package mana yang digunakan pada proyek ini untuk pesan toast?',
      options: <String>[
        'overlay_toast',
        'fluttertoast',
        'toastify',
        'easy_toast',
      ],
      correctIndex: 1,
    ),
  ];

  static const List<Color> _optionColors = <Color>[
    Color(0xFF0EA5E9),
    Color(0xFF8B5CF6),
    Color(0xFFEF4444),
    Color(0xFF10B981),
  ];

  int _currentQuestionIndex = 0;
  int _score = 0;
  int? _selectedOptionIndex;
  bool _answered = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ToastService.showStartToast();
    });
  }

  @override
  Widget build(BuildContext context) {
    final Question currentQuestion = _questions[_currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text('Soal ${_currentQuestionIndex + 1}/${_questions.length}'),
        backgroundColor: const Color(0xFF111827),
        foregroundColor: Colors.white,
      ),
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight - 32,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  _buildProgressCard(),
                  const SizedBox(height: 16),
                  _buildQuestionCard(currentQuestion),
                  const SizedBox(height: 16),
                  ...List<Widget>.generate(currentQuestion.options.length, (
                    int index,
                  ) {
                    return OptionButton(
                      text: currentQuestion.options[index],
                      baseColor: _optionColors[index % _optionColors.length],
                      isSelected: _selectedOptionIndex == index,
                      isAnswered: _answered,
                      isCorrectOption: currentQuestion.correctIndex == index,
                      onTap: () => _selectOption(index),
                    );
                  }),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProgressCard() {
    return Card(
      color: const Color(0xFFF8FAFC),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text(
              'Skor: $_score',
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: Color(0xFF0F172A),
              ),
            ),
            Text(
              'Sisa: ${_questions.length - _currentQuestionIndex - 1}',
              style: const TextStyle(fontSize: 14, color: Color(0xFF334155)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuestionCard(Question question) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        question.text,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: Colors.white,
          height: 1.35,
        ),
      ),
    );
  }

  Future<void> _selectOption(int optionIndex) async {
    if (_answered) {
      await ToastService.showErrorToast();
      return;
    }

    final Question currentQuestion = _questions[_currentQuestionIndex];
    final bool isCorrect = optionIndex == currentQuestion.correctIndex;

    setState(() {
      _selectedOptionIndex = optionIndex;
      _answered = true;
      if (isCorrect) {
        _score++;
      }
    });

    await ToastService.showAnswerSelectedToast(
      currentQuestion.options[optionIndex],
    );
    if (isCorrect) {
      await ToastService.showCorrectToast();
    } else {
      await ToastService.showWrongToast();
    }

    await Future<void>.delayed(const Duration(milliseconds: 900));
    await _moveToNextQuestion();
  }

  Future<void> _moveToNextQuestion() async {
    final bool isLastQuestion = _currentQuestionIndex == _questions.length - 1;

    if (isLastQuestion) {
      await ToastService.showEndToast();
      final double percentage = _score / _questions.length;
      if (percentage >= 0.7) {
        await ToastService.showHighScoreToast();
      } else {
        await ToastService.showLowScoreToast();
      }

      if (!mounted) {
        return;
      }

      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => ResultScreen(score: _score, total: _questions.length),
        ),
      );
      return;
    }

    final int nextQuestionNumber = _currentQuestionIndex + 2;
    await ToastService.showNextQuestionToast(nextQuestionNumber);

    if (!mounted) {
      return;
    }

    setState(() {
      _currentQuestionIndex++;
      _selectedOptionIndex = null;
      _answered = false;
    });
  }
}
