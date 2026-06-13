class TweetModel {
  int? comment;
  bool? isVerified;
  int? likes;
  DateTime? postDate;
  int? reposts;
  String? title;
  String? uid;
  String? username;


  TweetModel({
    this.comment,
    this.isVerified,
    this.likes,
    this.postDate,
    this.reposts,
    this.title,
    this.uid,
    this.username,
  });

  // Factory constructor for creating a TweetModel from JSON
  factory TweetModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return TweetModel();
    }

    return TweetModel(
      comment: json['comment'] ?? 0,
      isVerified: json['isVerified'] ?? false,
      likes: json['likes'] ?? 0,
      postDate: json['postDate'] != null 
          ? _parseDateTime(json['postDate']) 
          : DateTime.now(),
      reposts: json['reposts'] ?? 0,
      title: json['title'] ?? '',
      uid: json['uid'] ?? '',
      username: json['username'] ?? '',
    );
  }

  // Convert TweetModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'comment': comment ?? 0,
      'isVerified': isVerified ?? false,
      'likes': likes ?? 0,
      'postDate': postDate?.toIso8601String() ?? DateTime.now().toIso8601String(),
      'reposts': reposts ?? 0,
      'title': title ?? '',
      'uid': uid ?? '',
      'username': username ?? '',
    };
  }

  static DateTime _parseDateTime(dynamic dateTimeString) {
    try {
      if (dateTimeString is DateTime) {
        return dateTimeString;
      }
      if (dateTimeString is String) {
        return DateTime.parse(dateTimeString);
      }
      return DateTime.now();
    } catch (e) {
      return DateTime.now();
    }
  }

}