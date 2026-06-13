import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:twitter_app/core/utils/color_print.dart';
import 'package:twitter_app/feature/auth/cubit/auth_cubit.dart';
import 'package:twitter_app/feature/home/model/Tweet_model.dart';


import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(const HomeState()) {
    getPosts();
  }

  DocumentSnapshot? lastDocument;

  Future<void> likeTweet({required int likes, required String id}) async {
    isPostLoading.value = true;
    try {
      await FirebaseFirestore.instance
          .collection('posts')
          .doc(id)
          .update(({"likes": likes++}));
    } catch (e) {
      print(e);
    } finally {
      isPostLoading.value = false;
    }
  }

  Future<void> postTweet({required String content}) async {
    isPostLoading.value = true;
    try {
      await FirebaseFirestore.instance.collection('posts').add({
        "comment": 0,
        "uid": FirebaseAuth.instance.currentUser?.uid,
        "isVerified": true,
        "likes": 0,
        "username": FirebaseAuth.instance.currentUser?.email,
        "postDate": Timestamp.now(),
        "reposts": 0,
        "title": content,
      });
    } catch (e) {
      print(e);
    } finally {
      isPostLoading.value = false;
    }
  }

  void changeTab(int index) {
    emit(state.copyWith(selectedIndex: index));
  }

  Future<void> getPosts({int limit = 5}) async {
    if (state.isLoading == true) return;

    if (state.posts.isEmpty) {
      emit(state.copyWith(status: HomeStatus.loading));
    }

    try {
      Query query = FirebaseFirestore.instance.collection('posts').limit(limit);

      if (lastDocument != null && state.posts.isNotEmpty) {
        query = query.startAfterDocument(lastDocument!);
      }

      await Future.delayed(Duration(seconds: 2));

      if (state.posts.isNotEmpty) {
        emit(state.copyWith(isLoading: true));
      }

      final snapshot = await query.get();

      if (snapshot.docs.isEmpty) {
        'no data left'.printWarning();
        emit(state.copyWith(isLoading: false, status: HomeStatus.loaded));
        return;
      }

      lastDocument = snapshot.docs.last;

      final updateList = snapshot.docs
          .map((e) => TweetModel.fromJson(e.data() as Map<String, dynamic>?))
          .toList();
      emit(state.copyWith(
          posts: [...state.posts, ...updateList],
          status: HomeStatus.loaded,
          isLoading: false));
    } catch (e) {
      emit(state.copyWith(
          posts: [...state.posts], status: HomeStatus.error, isLoading: false));
    }
  }

  getTweets() {}
}