import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:greeno_app/features/cart/presentation/pages/cart_page.dart';
import 'package:greeno_app/features/favorite/presentation/pages/favorite_page.dart';
import 'package:greeno_app/features/profile/presentation/pages/profile_page.dart';

import '../../../../core/assets_date/iconBroken.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../auth/domain/entities/user_entity.dart';
import '../../../home/presentation/pages/home_page.dart';
import '../cubit/navigation_cubit.dart';

class NavigationView extends StatelessWidget {
  const NavigationView({
    super.key,
    required this.user
  });
  final UserEntity user;
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BlocBuilder<NavigationCubit, NavigationState>(
      builder: (context, state) {

        final pages = [
          HomePage(user: user,),
          FavoritePage(),
          CartPage(user: user,),
          ProfilePage(user: user),
        ];

        return Scaffold(
          body: IndexedStack(
            index: state.currentIndex,
            children: pages,
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: state.currentIndex,
            onTap: (index){
              context.read<NavigationCubit>().changeTab(index);
            },
            type: BottomNavigationBarType.fixed,
            selectedItemColor: AppColors.primary,
            unselectedItemColor: AppColors.textSecondary,
            items: [

              BottomNavigationBarItem(
                icon: Icon(IconBroken.Home),
                label: l10n.home,
              ),

              BottomNavigationBarItem(
                icon: Icon(IconBroken.Heart),
                label: l10n.favorites,
              ),

              BottomNavigationBarItem(
                icon: Icon(IconBroken.Bag),
                label: l10n.cart,
              ),

              BottomNavigationBarItem(
                icon: Icon(IconBroken.Profile),
                label: l10n.profile,
              ),
            ],
          ),
        );
      },
    );
  }
}