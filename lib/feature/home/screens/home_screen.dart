import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:twitter_app/core/router/app_router.dart';

import '../../../core/consts/app_colors.dart';
import '../../../core/consts/app_icons.dart';
import '../../../core/widgets/app_bottom_navigation.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../widgets/create_post_bottom_sheet.dart';
import '../widgets/home_top_bar.dart';
import '../widgets/tweet_card.dart';
import '../widgets/tweet_composer_card.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
   @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        context.read<HomeCubit>().getPosts();
      }
    });
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  void _showCreatePostSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => const CreatePostBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
     return Scaffold(
      appBar: const HomeTopBar(),
      backgroundColor: AppColors.scaffoldBackground,
      body: SingleChildScrollView(
        controller: scrollController,
        physics: AlwaysScrollableScrollPhysics(),
        child: RefreshIndicator.adaptive(
          onRefresh: () async {
            await context.read<HomeCubit>().getPosts();
          },
          child: Column(
            children: [
              TweetComposerCard(),
              BlocBuilder<HomeCubit, HomeState>(builder: (context, state) {
                if (state.status == HomeStatus.loading) {
                  return Center(
                    child: Text('Loading...'),
                  );
                  } else if (state.status == HomeStatus.loaded) {
                  return ListView.separated(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                    itemCount: state.isLoading
                        ? state.posts.length + 1
                        : state.posts.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 14),
                    itemBuilder: (context, index) {
                      final tweet = state.posts[index];
                      if (index == state.posts.length - 1) {
                        return Visibility(
                          visible: state.isLoading,
                          child: Center(
                            child: CircularProgressIndicator(),
                          ),
                        );
                      } else {
                        return TweetCard(
                          tweet: tweet,
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              AppRouter.tweetDetails,
                              arguments: tweet,
                            );
                          },
                        );
                      }
                    },
                  );
                } else if (state.status == HomeStatus.error) {
                  return Center(
                    child: TextButton(
                        onPressed: () {
                          context.read<HomeCubit>().getPosts();
                        },
                        child:
                            Text(state.errorText ?? 'Something went wrong !')),
                  );
                } else {
                  return SizedBox();
                }
              }),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showCreatePostSheet(context),
        backgroundColor: AppColors.purple,
        foregroundColor: AppColors.cardBorder,
        child: const Icon(AppIcons.tweet),
      ),
      bottomNavigationBar:
          BlocBuilder<HomeCubit, HomeState>(builder: (context, state) {
        return AppBottomNavigation(
          currentIndex: state.selectedIndex,
          onTap: (v) {
            context.read<HomeCubit>().changeTab(v);
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(AppIcons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(AppIcons.search),
              label: 'Search',
            ),
            BottomNavigationBarItem(
              icon: Icon(AppIcons.spaces),
              label: 'Spaces',
            ),
            BottomNavigationBarItem(
              icon: Icon(AppIcons.notifications),
              label: 'Alerts',
            ),
            BottomNavigationBarItem(
              icon: Icon(AppIcons.messages),
              label: 'Messages',
            ),
          ],
        );
        }),
    );
  }
}