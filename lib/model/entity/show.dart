import 'package:bookitnow/model/entity/cast.dart';
import 'package:bookitnow/model/entity/offer.dart';
import 'package:bookitnow/model/entity/user_review.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';

part 'show.g.dart';

@JsonSerializable()
class Show extends Equatable {
  final String id;
  final String name;
  final String thumb;
  final String cover;
  final String trailer;

  @JsonKey(name: "release_date")
  final int releaseDate;

  final int rate;
  final String votes;
  final List<String> tami;
  final List<String> tags;
  final int duration;
  final List<Offer> offers;

  @JsonKey(name: "total_reviews")
  final int totalReviews;

  @JsonKey(name: "latest_reviews")
  final UserReview latestReviews;

  final List<Cast> casts;

  const Show({
    required this.id,
    required this.name,
    required this.thumb,
    required this.cover,
    required this.trailer,
    required this.releaseDate,
    required this.rate,
    required this.votes,
    required this.tami,
    required this.tags,
    required this.duration,
    required this.offers,
    required this.totalReviews,
    required this.latestReviews,
    required this.casts,
  });

  factory Show.fromJson(Map<String, dynamic> json) => _$ShowFromJson(json);

  Map<String, dynamic> toJson() => _$ShowToJson(this);

  @override
  List<Object> get props => [
        id,
        name,
        thumb,
        cover,
        trailer,
        releaseDate,
        rate,
        votes,
        tags,
        duration,
        offers,
        totalReviews,
        latestReviews,
        casts
      ];

  @override
  String toString() {
    return 'Show{id: $id, name: $name, thumb: $thumb, cover: $cover, releaseDate: $releaseDate, trailer: $trailer, rate: $rate, votes: $votes, tags: $tags, duration: $duration, offers: $offers, totalReviews: $totalReviews, latestReviews: $latestReviews, casts: $casts}';
  }
}
