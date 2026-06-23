# AI Story Buddy & Quiz Component

A kid-friendly Flutter application built as part of the Peblo Mobile App Developer Internship Challenge.

The app introduces children to a short interactive story narrated using text-to-speech and then engages them with a quiz based on the story. The experience is designed to be playful, lightweight, and emotionally engaging.

---

##  Features

* Kid-friendly and colorful UI
* AI Buddy character (Pip the Robot)
* Text-to-Speech story narration using device TTS
* Loading state while preparing audio
* Dynamic quiz generated from JSON data
* Smooth quiz reveal after narration completion
* Wrong answer feedback with card shake and haptic response
* Happy/Sad buddy reactions based on user answers
* Confetti celebration on correct answers
* Lightweight architecture suitable for mid-range Android devices

---

##  Framework Chosen

**Flutter**

Flutter was chosen because it provides a fast development experience, smooth UI performance, and allows building beautiful cross-platform applications with a single codebase.

---

##  State Management

The application uses **Provider** for managing:

* Audio playback states
* Quiz visibility
* User answer states
* Buddy mood changes

Provider was selected because it is lightweight, easy to maintain, and well suited for small-to-medium applications.

---

##  Audio Flow

The application follows this flow:

1. User taps **"Read Me a Story"**
2. A loading state is shown
3. The story is narrated using Flutter TTS
4. When narration completes, a completion callback updates the state
5. The quiz appears with animation

---

##  Data-Driven Quiz

The quiz is generated from JSON data instead of hardcoded UI.

This approach allows future questions with different numbers of options (3, 4, or 5 choices) without requiring UI changes.

The quiz content is parsed through dedicated model classes and rendered dynamically using Flutter widgets.

---

##  Error Handling

The app includes:

* Audio loading states
* Exception handling using try-catch blocks
* Graceful fallback states
* Retry capability without crashing the app

---

##  Performance Considerations

To keep the application lightweight and smooth on mid-range Android devices:

* Provider Consumers are used to avoid unnecessary rebuilds.
* Stateless widgets are used wherever possible.
* Lightweight animations are preferred.
* Device Text-To-Speech is used instead of remote audio generation.
* UI components are modular and reusable.

---

##  Caching Approach

Since device Text-To-Speech was used, remote audio caching was not required.

If cloud-generated audio were introduced in the future, packages such as `flutter_cache_manager` could be used to cache audio files locally.

---

##  User Experience Enhancements

* Animated quiz appearance
* Shake animation on incorrect answers
* Haptic feedback for wrong answers
* Confetti animation for successful answers
* AI Buddy emotional reactions (happy and sad states)

---

##  Project Structure

```text
lib/
│
├── models/
├── providers/
├── services/
├── screens/
├── widgets/
└── utils/
```

This structure keeps the code organized, reusable, and easy to maintain.

---

##  AI Usage & Judgment

AI assistance was used for brainstorming architecture ideas, improving UI interactions, and refining animations.

Several generated suggestions were modified to better fit the application's Provider-based architecture and maintain clean separation of responsibilities.

The final implementation decisions and code structure were manually reviewed and adapted to suit the project requirements.

---

## 📹 Demonstrated Flow

* Story narration
* Loading state
* Animated quiz reveal
* Wrong answer feedback
* Correct answer celebration
* Buddy mood changes

---

Thank you for reviewing this submission.
