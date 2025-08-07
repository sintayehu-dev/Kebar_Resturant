// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registration_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RegistrationResponseImpl _$$RegistrationResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$RegistrationResponseImpl(
      email: json['email'] as String,
      id: (json['id'] as num).toInt(),
      userId: json['user_id'] as String,
    );

Map<String, dynamic> _$$RegistrationResponseImplToJson(
        _$RegistrationResponseImpl instance) =>
    <String, dynamic>{
      'email': instance.email,
      'id': instance.id,
      'user_id': instance.userId,
    };
