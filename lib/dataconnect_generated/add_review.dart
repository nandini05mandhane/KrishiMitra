part of 'dataconnect_generated.dart';

import 'dart:convert';

import 'package:krishimitra/dataconnect_generated/create_movie.dart';

class AddReviewVariablesBuilder {
  String movieId;
  int rating;
  String reviewText;

  final FirebaseDataConnect _dataConnect;

  AddReviewVariablesBuilder(
    this._dataConnect, {
    required this.movieId,
    required this.rating,
    required this.reviewText,
  });

  final AddReviewData Function(dynamic) dataDeserializer =
      (dynamic json) => AddReviewData.fromJson(json is String ? jsonDecode(json) : json);

  final String Function(AddReviewVariables) varsSerializer =
      (AddReviewVariables vars) => jsonEncode(vars.toJson());

  Future<OperationResult<AddReviewData, AddReviewVariables>> execute() => ref().execute();

  MutationRef<AddReviewData, AddReviewVariables> ref() {
    final vars = AddReviewVariables(movieId: movieId, rating: rating, reviewText: reviewText);
    return _dataConnect.mutation<AddReviewData, AddReviewVariables>(
      "AddReview",
      dataDeserializer,
      varsSerializer,
      vars,
    );
  }
}

class AddReviewReviewUpsert {
  final String userId;
  final String movieId;

  AddReviewReviewUpsert({required this.userId, required this.movieId});

  factory AddReviewReviewUpsert.fromJson(dynamic json) {
    final map = json is String ? jsonDecode(json) : (json as Map<String, dynamic>);
    return AddReviewReviewUpsert(
      userId: nativeFromJson<String>(map['userId']),
      movieId: nativeFromJson<String>(map['movieId']),
    );
  }

  Map<String, dynamic> toJson() => {'userId': nativeToJson<String>(userId), 'movieId': nativeToJson<String>(movieId)};
}

class AddReviewData {
  final AddReviewReviewUpsert review_upsert;
  AddReviewData({required this.review_upsert});

  factory AddReviewData.fromJson(dynamic json) {
    final map = json is String ? jsonDecode(json) : (json as Map<String, dynamic>);
    return AddReviewData(review_upsert: AddReviewReviewUpsert.fromJson(map['review_upsert']));
  }

  Map<String, dynamic> toJson() => {'review_upsert': review_upsert.toJson()};
}

class AddReviewVariables {
  final String movieId;
  final int rating;
  final String reviewText;

  @Deprecated('fromJson is deprecated for Variable classes')
  factory AddReviewVariables.fromJson(Map<String, dynamic> json) => AddReviewVariables(
        movieId: nativeFromJson<String>(json['movieId']),
        rating: nativeFromJson<int>(json['rating']),
        reviewText: nativeFromJson<String>(json['reviewText']),
      );

  AddReviewVariables({required this.movieId, required this.rating, required this.reviewText});

  Map<String, dynamic> toJson() =>
      {'movieId': nativeToJson<String>(movieId), 'rating': nativeToJson<int>(rating), 'reviewText': nativeToJson<String>(reviewText)};
}
