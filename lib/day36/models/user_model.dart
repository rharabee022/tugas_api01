import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel {
  final String? id;
  final String? name;
  final String? email;
  
  @JsonKey(name: 'jenis_kelamin')
  final String? gender;
  
  @JsonKey(name: 'profile_photo_url')
  final String? profilePhoto;
  
  @JsonKey(name: 'batch_ke')
  final String? batchId;
  
  @JsonKey(name: 'training_title')
  final String? trainingId;

  UserModel({
    this.id,
    this.name,
    this.email,
    this.gender,
    this.profilePhoto,
    this.batchId,
    this.trainingId,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    // Konversi angka ke string untuk menghindari error type mismatch
    if (json['id'] != null) json['id'] = json['id'].toString();
    if (json['batch_ke'] != null) json['batch_ke'] = json['batch_ke'].toString();
    
    return _$UserModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}
