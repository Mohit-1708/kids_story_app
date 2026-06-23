import 'package:flutter/material.dart';
import 'package:pablo_intern/widgets/custom_header.dart';
import '../widgets/buddy_image.dart';
import '../widgets/read_story_button.dart';
import '../widgets/story_card.dart';
import '../utils/app_colors.dart';
import 'package:provider/provider.dart';
import '../providers/story_provider.dart';
import '../widgets/quiz_card.dart';

class StoryScreen extends StatelessWidget {
  const StoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.backgroundTop, AppColors.backgroundBottom],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              children: [
                const CustomHeader(),

                const SizedBox(height: 20),

                const BuddyImage(),

                const SizedBox(height: 25),

                const ReadStoryButton(),

                const SizedBox(height: 20),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 700),
                  switchInCurve: Curves.easeOutBack,
                  switchOutCurve: Curves.easeIn,
                  transitionBuilder: (child, animation) {
                    return SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 0.3),
                        end: Offset.zero,
                      ).animate(animation),
                      child: FadeTransition(opacity: animation, child: child),
                    );
                  },
                  child: context.watch<StoryProvider>().showQuiz
                      ? const QuizCard(key: ValueKey('quiz'))
                      : const SizedBox(key: ValueKey('empty')),
                ),
                const SizedBox(height: 25),
                const StoryCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
