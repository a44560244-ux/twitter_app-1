import 'package:flutter/widgets.dart';
import 'package:twitter_app/feature/home/model/Tweet_model.dart';

class HomeState {
  final int selectedIndex;
  final bool isLoading;
  final List<TweetModel> posts;
  final String? errorText;
  final HomeStatus status;

  const HomeState({
    this.status = HomeStatus.initial,
    this.errorText,
    this.posts = const [],
    this.isLoading = false,
    this.selectedIndex = 0,
  });

  HomeState copyWith({
    int? selectedIndex,
    bool? isLoading,
    List<TweetModel>? posts,
    String? errorText,
    HomeStatus? status,
  }) {
    return HomeState(
      status: status ?? this.status,
      isLoading: isLoading ?? this.isLoading,
      posts: posts ?? this.posts,
      errorText: errorText ?? this.errorText,
      selectedIndex: selectedIndex ?? this.selectedIndex,
    );
  }
}

enum HomeStatus {
  initial,
  loading,
  error,
  loaded,
}

ValueNotifier<bool> isPostLoading = ValueNotifier(false);