import 'package:dartz/dartz.dart';
import 'package:greeno_app/core/errors/failures.dart';
import 'package:greeno_app/features/profile/domain/repository/profile_repository.dart';

class UploadProfileImageUseCase {
  final ProfileRepository repository;

  UploadProfileImageUseCase({required this.repository});

  Future<Either<Failure,String>> call({required String imagePath}){
    return repository.uploadProfileImage(imagePath);
  }
}