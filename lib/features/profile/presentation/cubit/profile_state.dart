import 'package:equatable/equatable.dart';
import 'package:greeno_app/features/auth/domain/entities/user_entity.dart';

abstract class ProfileState extends Equatable {
  const ProfileState();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class ProfileInitial extends ProfileState{}

class ProfileImageUploading extends ProfileState{}

class ProfileImageUploadSuccess extends ProfileState{
  final String imageUrl;

  const ProfileImageUploadSuccess({required this.imageUrl});
  @override
  // TODO: implement props
  List<Object?> get props => [imageUrl];
}

class ProfileUpdating extends ProfileState{}

class ProfileUpdateSuccess extends ProfileState{
  final UserEntity user;

  const ProfileUpdateSuccess({required this.user});

  @override
  // TODO: implement props
  List<Object?> get props => [user];
}

class ProfileError extends ProfileState{
  final String message;

  const ProfileError({required this.message});
  @override
  // TODO: implement props
  List<Object?> get props => [message];
}
