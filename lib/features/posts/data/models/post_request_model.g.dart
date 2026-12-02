// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreatePostRequest _$CreatePostRequestFromJson(Map<String, dynamic> json) =>
    _CreatePostRequest(
      userId: (json['userId'] as num).toInt(),
      title: json['title'] as String,
      body: json['body'] as String,
    );

Map<String, dynamic> _$CreatePostRequestToJson(_CreatePostRequest instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'title': instance.title,
      'body': instance.body,
    };

_UpdatePostRequest _$UpdatePostRequestFromJson(Map<String, dynamic> json) =>
    _UpdatePostRequest(
      id: (json['id'] as num).toInt(),
      userId: (json['userId'] as num).toInt(),
      title: json['title'] as String,
      body: json['body'] as String,
    );

Map<String, dynamic> _$UpdatePostRequestToJson(_UpdatePostRequest instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'title': instance.title,
      'body': instance.body,
    };

_PatchPostRequest _$PatchPostRequestFromJson(Map<String, dynamic> json) =>
    _PatchPostRequest(
      userId: (json['userId'] as num?)?.toInt(),
      title: json['title'] as String?,
      body: json['body'] as String?,
    );

Map<String, dynamic> _$PatchPostRequestToJson(_PatchPostRequest instance) =>
    <String, dynamic>{
      'userId': ?instance.userId,
      'title': ?instance.title,
      'body': ?instance.body,
    };
