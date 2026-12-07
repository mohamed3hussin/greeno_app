import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greeno_app/core/assets_date/iconBroken.dart';
import 'package:greeno_app/core/theme/app_colors.dart';
import 'package:greeno_app/core/theme/app_text_styles.dart';
import 'package:greeno_app/features/auth/domain/entities/user_entity.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.onTap,
    required this.user
  });
  final VoidCallback onTap;
  final UserEntity user;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
        child: Stack(
          children: [

            Container(
              width: double.infinity,
              height: 150.h,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.primary,
                    AppColors.primary.withValues(alpha: 0.75),
                  ],
                ),
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(3.r),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: SizedBox(
                        width: 80.r,
                        height: 80.r,
                        child: ClipOval(
                          child: user.profileImage != null &&
                              user.profileImage!.isNotEmpty
                              ? Image.network(
                            user.profileImage!,
                            width: 80.r,
                            height: 80.r,
                            fit: BoxFit.cover,
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            },
                            errorBuilder: (context, error, stackTrace) {
                              return const Center(
                                child: Icon(
                                  Icons.broken_image_rounded,
                                  size: 30,
                                ),
                              );
                            },
                          )
                              : Container(
                            color: Colors.white,
                            child: Icon(
                              Icons.person,
                              size: 35.sp,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w,),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              user.name,
                              style: AppTextStyles.title.copyWith(
                                color: AppColors.background,
                                fontWeight: FontWeight.bold
                              ),
                            ),
                            SizedBox(height: 8.h,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Icon(IconBroken.Message,color: Colors.white,),
                                SizedBox(width: 4.w,),
                                Expanded(
                                  child: Text(
                                    user.email,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTextStyles.body.copyWith(
                                        color: AppColors.background,
                                        fontWeight: FontWeight.w600,

                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 8.h,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Icon(IconBroken.Call,color: Colors.white,),
                                SizedBox(width: 4.w,),
                                Expanded(
                                  child: Text(
                                    user.phone,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTextStyles.body.copyWith(
                                      color: AppColors.background,
                                      fontWeight: FontWeight.w600,

                                    ),
                                  ),
                                ),
                              ],
                            ),

                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              right: -15,
              bottom: -20,
              child: Icon(
                Icons.eco,
                size: 130.sp,
                color: Colors.white.withValues(alpha: 0.12),
              ),
            ),

            Positioned(
              left: 15.w,
              top: 5.h,
              child: Icon(
                Icons.eco,
                size: 45.sp,
                color: Colors.white.withValues(alpha: 0.10),
              ),
            ),
            Positioned(
              left: 15.w,
              bottom: 5.h,
              child: Icon(
                Icons.eco,
                size: 45.sp,
                color: Colors.white.withValues(alpha: 0.10),
              ),
            ),
          ],
        )
    );
  }
}
