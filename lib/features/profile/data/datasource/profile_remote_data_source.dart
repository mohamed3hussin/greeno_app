import 'package:greeno_app/features/auth/data/models/user_model.dart';

abstract class ProfileRemoteDataSource {
  Future<void> updateProfile(UserModel user);
  Future<String> uploadProfileImage(String imagePath);
}