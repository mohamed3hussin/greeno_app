import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:greeno_app/features/auth/domain/entities/user_entity.dart';
import 'package:greeno_app/features/profile/domain/usecases/update_profile_use_case.dart';
import 'package:greeno_app/features/profile/domain/usecases/upload_profile_image_use_case.dart';
import 'package:greeno_app/features/profile/presentation/cubit/profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final UpdateProfileUseCase updateProfileUseCase;
  final UploadProfileImageUseCase uploadProfileImageUseCase;

  ProfileCubit({
    required this.updateProfileUseCase,
    required this.uploadProfileImageUseCase,
  }):super(ProfileInitial());

  Future<void> uploadProfileImage({required String imagePath})async{
    emit(ProfileImageUploading());
    final result = await uploadProfileImageUseCase(imagePath: imagePath);
    result.fold(
        (failure){
          emit(ProfileError(message: failure.message));
        },
        (imageUrl){
          emit(ProfileImageUploadSuccess(imageUrl: imageUrl));
        },
    );
  }

  Future<void>updateProfile({required UserEntity user})async{
    emit(ProfileUpdating());
    final result = await updateProfileUseCase(user: user);
    result.fold(
        (failure){
          emit(ProfileError(message: failure.message));
        },
        (_){
          emit(ProfileUpdateSuccess(user: user));
        },
    );
  }

  Future<void> saveProfile({
    required UserEntity user,
    String? imagePath,
  }) async {
    String? imageUrl;

    // Upload image only if the user selected a new one.
    if (imagePath != null) {
      emit(ProfileImageUploading());

      final uploadResult = await uploadProfileImageUseCase(
        imagePath: imagePath,
      );

      imageUrl = uploadResult.fold(
            (failure) {
          emit(ProfileError(message: failure.message));
          return null;
        },
            (url) => url,
      );

      if (imageUrl == null) return;
    }

    // Preserve the existing user data.
    final updatedUser = UserEntity(
      uid: user.uid,
      name: user.name,
      email: user.email,
      phone: user.phone,
      address: user.address,
      createdAt: user.createdAt,
      profileImage: imageUrl ?? user.profileImage,
    );

    emit(ProfileUpdating());

    final result = await updateProfileUseCase(user: updatedUser);

    result.fold(
          (failure) => emit(ProfileError(message: failure.message)),
          (_) => emit(ProfileUpdateSuccess(user: updatedUser)),
    );
  }

}