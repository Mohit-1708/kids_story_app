import 'package:flutter/material.dart';
import 'package:pablo_intern/app_text_styles.dart';
import 'package:provider/provider.dart';

import '../providers/story_provider.dart';

class BuddyImage extends StatefulWidget {
  const BuddyImage({super.key});

  @override
  State<BuddyImage> createState() => _BuddyImageState();
}

class _BuddyImageState extends State<BuddyImage>
    with SingleTickerProviderStateMixin {
  late AnimationController _slideController;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(-1.0, 0.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOut));

    _slideController.forward();
  }

  @override
  void dispose() {
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<StoryProvider>();

    String imagePath = "assets/images/robot.png";
    String buddyText = "Hi! I'm Pip 👋";

    if (provider.buddyMood == "happy") {
      imagePath = "assets/images/robot_happy.png";
      buddyText = "Yay! Great Job! 🎉";
    } else if (provider.buddyMood == "sad") {
      imagePath = "assets/images/robot_sad.png";
      buddyText = "Oops! Try Again 😊";
    }

    return Column(
      children: [
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 400),
          child: Container(
            key: ValueKey(buddyText),
            padding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              buddyText,
              style: AppTextStyles.body,
            ),
          ),
        ),

        const SizedBox(height: 20),

        SlideTransition(
          position: _slideAnimation,
          child: Container(
            height: 150,
            width: 150,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white,
                width: 3,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 10,
                ),
              ],
            ),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              transitionBuilder: (child, animation) {
                return ScaleTransition(
                  scale: animation,
                  child: FadeTransition(
                    opacity: animation,
                    child: child,
                  ),
                );
              },
              child: ClipOval(
                key: ValueKey(imagePath),
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}