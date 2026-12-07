import 'package:dartz/dartz.dart';
import 'package:greeno_app/core/errors/failures.dart';
import 'package:greeno_app/features/auth/domain/entities/user_entity.dart';

abstract class ProfileRepository {
  Future<Either<Failure,void>> updateProfile(UserEntity user);
  Future<Either<Failure,String>> uploadProfileImage(String imagePath);
}