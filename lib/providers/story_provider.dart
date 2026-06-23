import 'package:flutter/material.dart';
import '../services/tts_service.dart';
import '../models/story_model.dart';
import '../utils/story_data.dart';
import '../models/quiz_model.dart';
import '../utils/quiz_data.dart';

enum AudioState { idle, loading, playing, completed, error }

class StoryProvider extends ChangeNotifier {
  final TTSService _ttsService = TTSService();

  AudioState audioState = AudioState.idle;

  bool showQuiz = false;

  final StoryModel story = StoryModel.fromJson(storyJson);
  final QuizModel quiz = QuizModel.fromJson(quizJson);

  String? selectedAnswer;
  bool? isCorrect;
  String buddyMood = "normal";
  Future<void> readStory() async {
    try {
      audioState = AudioState.loading;
      notifyListeners();

      await Future.delayed(const Duration(seconds: 2));

      audioState = AudioState.playing;
      notifyListeners();

      _ttsService.setCompletionHandler(() {
        audioState = AudioState.completed;
        showQuiz = true;
        notifyListeners();
      });

      await _ttsService.speak(story.content);
    } catch (e) {
      audioState = AudioState.error;
      notifyListeners();
    }
  }

 void checkAnswer(String answer) {
  selectedAnswer = answer;

  if (answer == quiz.answer) {
    isCorrect = true;
    buddyMood = "happy";
  } else {
    isCorrect = false;
    buddyMood = "sad";
  }

  notifyListeners();
}
}
