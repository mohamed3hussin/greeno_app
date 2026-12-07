import 'package:dartz/dartz.dart';
import 'package:greeno_app/core/errors/failures.dart';
import 'package:greeno_app/features/auth/data/models/user_model.dart';
import 'package:greeno_app/features/auth/domain/entities/user_entity.dart';
import 'package:greeno_app/features/profile/data/datasource/profile_remote_data_source.dart';
import 'package:greeno_app/features/profile/domain/repository/profile_repository.dart';

import '../../../../core/errors/exceptions.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepositoryImpl({required this.remoteDataSource});
  @override
  Future<Either<Failure, void>> updateProfile(UserEntity user) async{
    try{
      final userModel = UserModel.fromEntity(user);
      await remoteDataSource.updateProfile(userModel);
      return const Right(null);
    }on AuthException catch (e) {
      return Left(AuthFailure(message: e.message));

    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));

    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));

    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> uploadProfileImage(String imagePath) async{
   
   try{
     final imageUrl = await remoteDataSource.uploadProfileImage(imagePath);
     return Right(imageUrl);
   }on ServerException catch (e) {
     return Left(ServerFailure(message: e.message));

   } on NetworkException catch (e) {
     return Left(NetworkFailure(message: e.message));
   }
  }
}