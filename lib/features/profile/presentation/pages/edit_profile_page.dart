
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:greeno_app/core/constants/custom_text_field.dart';
import 'package:greeno_app/core/constants/primary_button.dart';
import 'package:greeno_app/core/theme/app_colors.dart';
import 'package:greeno_app/features/auth/domain/entities/user_entity.dart';
import 'package:greeno_app/features/auth/domain/entities/address_entity.dart';
import 'package:greeno_app/features/auth/presentation/widgets/auth_background.dart';
import 'package:greeno_app/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:greeno_app/features/profile/presentation/cubit/profile_state.dart';
import 'package:greeno_app/l10n/app_localizations.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({
    super.key,
    required this.user,
  });

  final UserEntity user;

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController nameController;
  late final TextEditingController phoneController;
  late final TextEditingController addressController;

  String? selectedImagePath;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(text: widget.user.name);
    phoneController = TextEditingController(text: widget.user.phone);
    addressController = TextEditingController(
      text: widget.user.address.fullAddress,
    );
  }

  Future<void> pickImage() async {
    final picker = ImagePicker();

    final image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image != null) {
      setState(() {
        selectedImagePath = image.path;
      });
    }
  }

  void saveProfile() {
    if (!_formKey.currentState!.validate()) return;

    final updatedUser = UserEntity(
      uid: widget.user.uid,
      name: nameController.text.trim(),
      email: widget.user.email,
      phone: phoneController.text.trim(),
      createdAt: widget.user.createdAt,
      profileImage: widget.user.profileImage,
      address: AddressEntity(
        latitude: widget.user.address.latitude,
        longitude: widget.user.address.longitude,
        fullAddress: addressController.text.trim(),
        city: widget.user.address.city,
        governorate: widget.user.address.governorate,
        country: widget.user.address.country,
      ),
    );

    context.read<ProfileCubit>().saveProfile(
      user: updatedUser,
      imagePath: selectedImagePath,
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final ImageProvider? avatarImage = selectedImagePath != null
        ? FileImage(File(selectedImagePath!))
        : (widget.user.profileImage != null &&
        widget.user.profileImage!.isNotEmpty
        ? NetworkImage(widget.user.profileImage!)
        : null);

    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state is ProfileUpdateSuccess) {
          Navigator.of(context).pop(state.user);
        }

        if (state is ProfileError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      builder: (context, state) {
        final isLoading = state is ProfileUpdating ||
            state is ProfileImageUploading;

        return ColoredBox(
          color: Colors.white,
          child: Stack(
            children: [
              const AuthBackground(),

              Scaffold(
                backgroundColor: Colors.transparent,
                appBar: AppBar(
                  title: Text(l10n.editProfile),
                  backgroundColor: Colors.transparent,
                  surfaceTintColor: Colors.transparent,
                  elevation: 0,
                ),
                body: SafeArea(
                  child: Theme(
                    data: Theme.of(context).copyWith(
                      textSelectionTheme: const TextSelectionThemeData(
                        cursorColor: AppColors.primary,
                        selectionColor: Color(0x553A8D5D),
                        selectionHandleColor: AppColors.primary,
                      ),
                    ),
                    child: SingleChildScrollView(
                      padding: EdgeInsets.symmetric(
                        horizontal: 24.w,
                        vertical: 20.h,
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            GestureDetector(
                              onTap: isLoading ? null : pickImage,
                              child: Tooltip(
                                message: l10n.changeProfilePhoto,
                                child: Stack(
                                  children: [
                                    CircleAvatar(
                                      radius: 55.r,
                                      backgroundColor:
                                      AppColors.primary.withValues(
                                        alpha: 0.15,
                                      ),
                                      backgroundImage: avatarImage,
                                      child: avatarImage == null
                                          ? Icon(
                                        Icons.person,
                                        size: 55.sp,
                                        color: AppColors.primary,
                                      )
                                          : null,
                                    ),
                                    Positioned(
                                      bottom: 0,
                                      right: 0,
                                      child: CircleAvatar(
                                        radius: 18.r,
                                        backgroundColor: AppColors.primary,
                                        child: Icon(
                                          Icons.camera_alt,
                                          color: Colors.white,
                                          size: 18.sp,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            SizedBox(height: 30.h),

                            CustomTextField(
                              controller: nameController,
                              labelText: l10n.name,
                              hintText: l10n.name,
                              prefixIcon: const Icon(
                                Icons.person_outline,
                                color: AppColors.primary,
                              ),
                              textInputAction: TextInputAction.done,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return l10n.profileNameRequired;
                                }

                                return null;
                              },
                            ),

                            SizedBox(height: 18.h),

                            CustomTextField(
                              controller: phoneController,
                              labelText: l10n.phone,
                              hintText: l10n.phone,
                              prefixIcon: const Icon(
                                Icons.phone_outlined,
                                color: AppColors.primary,
                              ),
                              keyboardType: TextInputType.phone,
                              textInputAction: TextInputAction.done,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return l10n.profilePhoneRequired;
                                }

                                final digits = value.replaceAll(
                                  RegExp(r'\D'),
                                  '',
                                );

                                if (digits.length < 10 ||
                                    digits.length > 15) {
                                  return l10n.profilePhoneInvalid;
                                }

                                return null;
                              },
                            ),

                            SizedBox(height: 18.h),

                            CustomTextField(
                              controller: addressController,
                              labelText: l10n.address,
                              hintText: l10n.address,
                              textInputAction: TextInputAction.done,
                              prefixIcon: const Icon(
                                Icons.location_on_outlined,
                                color: AppColors.primary,
                              ),
                              maxLines: 2,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return l10n.profileAddressRequired;
                                }

                                return null;
                              },
                            ),

                            SizedBox(height: 30.h),

                            PrimaryButton(
                              text: l10n.saveChanges,
                              isLoading: isLoading,
                              onPressed: saveProfile,
                            ),

                            SizedBox(height: 30.h),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
