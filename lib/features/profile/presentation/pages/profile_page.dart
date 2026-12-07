import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:greeno_app/core/routes/route_names.dart';
import 'package:greeno_app/core/theme/app_colors.dart';
import 'package:greeno_app/core/theme/app_text_styles.dart';
import 'package:greeno_app/features/auth/domain/entities/user_entity.dart';
import 'package:greeno_app/features/home/presentation/widgets/home_icon_button.dart';
import 'package:greeno_app/features/profile/presentation/widget/profile_view.dart';

import '../../../../l10n/app_localizations.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({
    super.key,
    required this.user
  });
  final UserEntity user;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late UserEntity currentUser;
  @override
  void initState() {
    super.initState();
    currentUser = widget.user;
  }
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: EdgeInsets.only(left: 8.w),
          child: Text(l10n.profile),
        ),
        centerTitle: false,
        actions: [
          HomeIconButton(
              icon: Icons.edit,
              onPressed: ()async{
                final updateUser = await
                context.push<UserEntity>(RouteNames.editProfile,extra: currentUser);
                if(updateUser != null){
                  setState(() {
                    currentUser = updateUser;
                  });
                }
              },
              color: AppColors.primary,
          ),
        ],
        actionsPadding: EdgeInsets.only(right: 10.w),
      ),
      body: ProfileView(user: currentUser,),
    );
  }
}
