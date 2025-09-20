// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'show.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Show _$ShowFromJson(Map<String, dynamic> json) => Show(
  id: json['id'] as String,
  name: json['name'] as String,
  thumb: json['thumb'] as String,
  cover: json['cover'] as String,
  trailer: json['trailer'] as String,
  releaseDate: (json['release_date'] as num).toInt(),
  rate: (json['rate'] as num).toInt(),
  votes: json['votes'] as String,
  tami: (json['tami'] as List<dynamic>).map((e) => e as String).toList(),
  tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
  duration: (json['duration'] as num).toInt(),
  offers: (json['offers'] as List<dynamic>)
      .map((e) => Offer.fromJson(e as Map<String, dynamic>))
      .toList(),
  totalReviews: (json['total_reviews'] as num).toInt(),
  latestReviews: UserReview.fromJson(
    json['latest_reviews'] as Map<String, dynamic>,
  ),
  casts: (json['casts'] as List<dynamic>)
      .map((e) => Cast.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ShowToJson(Show instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'thumb': instance.thumb,
  'cover': instance.cover,
  'trailer': instance.trailer,
  'release_date': instance.releaseDate,
  'rate': instance.rate,
  'votes': instance.votes,
  'tami': instance.tami,
  'tags': instance.tags,
  'duration': instance.duration,
  'offers': instance.offers,
  'total_reviews': instance.totalReviews,
  'latest_reviews': instance.latestReviews,
  'casts': instance.casts,
};
