import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:pablo_intern/app_text_styles.dart';
import 'package:provider/provider.dart';
import 'package:vibration/vibration.dart';

import '../providers/story_provider.dart';
import 'option_button.dart';

class QuizCard extends StatefulWidget {
  const QuizCard({super.key});

  @override
  State<QuizCard> createState() => _QuizCardState();
}

class _QuizCardState extends State<QuizCard> {
  late ConfettiController _confettiController;
  double _shakeOffset = 0;

  @override
  void initState() {
    super.initState();

    _confettiController = ConfettiController(
      duration: const Duration(seconds: 2),
    );
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  Future<void> _handleAnswer(StoryProvider provider, String option) async {
    provider.checkAnswer(option);

    if (provider.isCorrect == true) {
      _confettiController.play();
    } else {
      await _shakeCard();

      if (await Vibration.hasVibrator()) {
        await Vibration.vibrate(duration: 300);
      }
    }
  }

  Future<void> _shakeCard() async {
    setState(() => _shakeOffset = -10);
    await Future.delayed(const Duration(milliseconds: 50));

    setState(() => _shakeOffset = 10);
    await Future.delayed(const Duration(milliseconds: 50));

    setState(() => _shakeOffset = -10);
    await Future.delayed(const Duration(milliseconds: 50));

    setState(() => _shakeOffset = 10);
    await Future.delayed(const Duration(milliseconds: 50));

    setState(() => _shakeOffset = 0);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<StoryProvider>();

    return Stack(
      alignment: Alignment.topCenter,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 60),

          transform: Matrix4.translationValues(_shakeOffset, 0, 0),

          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  provider.quiz.question,
                  style: AppTextStyles.headingMedium,
                ),

                const SizedBox(height: 20),

                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: provider.quiz.options.length,
                  itemBuilder: (context, index) {
                    final option = provider.quiz.options[index];

                    return OptionButton(
                      text: option,
                      onTap: () {
                        _handleAnswer(provider, option);
                      },
                    );
                  },
                ),

                if (provider.selectedAnswer != null)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text(
                        provider.isCorrect == true
                            ? "🎉 Great Job!"
                            : "❌ Try Again!",
                        style: AppTextStyles.bodySmall.copyWith(
                          color: provider.isCorrect == true
                              ? Colors.green
                              : Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),

        ConfettiWidget(
          confettiController: _confettiController,
          blastDirectionality: BlastDirectionality.explosive,
          shouldLoop: false,
          numberOfParticles: 30,
          gravity: 0.2,
        ),
      ],
    );
  }
}
