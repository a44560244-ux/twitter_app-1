
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:twitter_app/feature/auth/cubit/auth_cubit.dart';
import 'package:twitter_app/feature/home/cubit/home_cubit.dart';
import 'package:twitter_app/feature/home/cubit/home_state.dart';

import '../../../core/consts/app_colors.dart';
import '../../../core/consts/app_strings.dart';
import '../../../core/widgets/app_avatar.dart';
class TweetComposerCard extends StatefulWidget {
  const TweetComposerCard({super.key});

  @override
  State<TweetComposerCard> createState() => _TweetComposerCardState();
}

class _TweetComposerCardState extends State<TweetComposerCard> {
  final TextEditingController textEditingController = TextEditingController();

  @override
  void dispose() {
    textEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             AppAvatar(
                label: FirebaseAuth.instance.currentUser?.email?[0] ?? '0'),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   TextField(
                    controller: textEditingController,
                  ),
                  const SizedBox(height: 16),
                  const Divider(height: 1),
                  const SizedBox(height: 12),
                    ValueListenableBuilder(
                    valueListenable: isPostLoading,
                    builder: (context, child, value) {
                      return Align(
                        alignment: Alignment.centerRight,
                        child: isPostLoading.value == true ? CircularProgressIndicator() : FilledButton(
                          onPressed: () {
                            if (textEditingController.text.isNotEmpty) {
                              context
                                  .read<HomeCubit>()
                                  .postTweet(content: textEditingController.text);
                              textEditingController.clear();
                            }
                          },
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.purple,
                            foregroundColor: Colors.white,
                          ),
                          child: const Text('Post'),
                        ),
                      );
                    }
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}