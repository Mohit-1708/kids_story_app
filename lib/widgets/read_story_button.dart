import 'package:flutter/material.dart';
import 'package:pablo_intern/app_text_styles.dart';
import 'package:provider/provider.dart';
import '../providers/story_provider.dart';
import '../utils/app_colors.dart';

class ReadStoryButton extends StatefulWidget {
  const ReadStoryButton({super.key});

  @override
  State<ReadStoryButton> createState() => _ReadStoryButtonState();
}

class _ReadStoryButtonState extends State<ReadStoryButton>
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
      begin: const Offset(0.0, 1.0),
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

    return SlideTransition(
      position: _slideAnimation,
      child: SizedBox(
        width: double.infinity,
        height: 62,
        child: ElevatedButton(

          onPressed: provider.audioState == AudioState.loading ||
                  provider.audioState == AudioState.playing
              ? null
              : () {
                  context.read<StoryProvider>().readStory();
                },

          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.yellow,
            foregroundColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
          ),

          child: provider.audioState == AudioState.loading
              ? const SizedBox(
                  height: 25,
                  width: 25,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                  ),
                )
              : const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.volume_up),
                    SizedBox(width: 10),
                    Text(
                      "Read Me a Story",
                      style: AppTextStyles.headingMedium,
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}