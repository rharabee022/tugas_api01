// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
  id: json['id'] as String?,
  name: json['name'] as String?,
  email: json['email'] as String?,
  gender: json['jenis_kelamin'] as String?,
  profilePhoto: json['profile_photo_url'] as String?,
  batchId: json['batch_ke'] as String?,
  trainingId: json['training_title'] as String?,
);

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'email': instance.email,
  'jenis_kelamin': instance.gender,
  'profile_photo_url': instance.profilePhoto,
  'batch_ke': instance.batchId,
  'training_title': instance.trainingId,
};
