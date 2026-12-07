import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:greeno_app/core/routes/route_names.dart';
import 'package:greeno_app/features/auth/domain/entities/address_entity.dart';
import 'package:greeno_app/features/auth/domain/entities/user_entity.dart';
import 'package:greeno_app/features/auth/presentation/pages/address_page.dart';
import 'package:greeno_app/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:greeno_app/features/auth/presentation/pages/login_page.dart';
import 'package:greeno_app/features/auth/presentation/pages/register_page.dart';
import 'package:greeno_app/features/auth/presentation/pages/verify_email_page.dart';
import 'package:greeno_app/features/cart/presentation/pages/cart_page.dart';
import 'package:greeno_app/features/checkout/domain/entities/order_entity.dart';
import 'package:greeno_app/features/checkout/presentation/pages/select_delivery_address_page.dart';
import 'package:greeno_app/features/home/domain/entities/product_entity.dart';
import 'package:greeno_app/features/home/presentation/pages/all_categories_page.dart';
import 'package:greeno_app/features/home/presentation/pages/home_page.dart';
import 'package:greeno_app/features/home/presentation/pages/product_details_page.dart';
import 'package:greeno_app/features/navigation/presentation/pages/navigation_page.dart';
import 'package:greeno_app/features/orders/presentation/pages/order_details_page.dart';
import 'package:greeno_app/features/orders/presentation/pages/orders_page.dart';
import 'package:greeno_app/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:greeno_app/features/profile/presentation/pages/edit_profile_page.dart';
import 'package:greeno_app/features/settings/presentation/pages/setting_page.dart';

import '../../features/auth/domain/entities/register_data_entity.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/cart/presentation/cubit/cart_cubit.dart';
import '../../features/checkout/presentation/pages/checkout_page.dart';
import '../../features/favorite/presentation/cubit/favorite_cubit.dart';
import '../../features/favorite/presentation/pages/favorite_page.dart';
import '../../features/home/domain/entities/category_entity.dart';
import '../../features/home/presentation/pages/category_products_page.dart';
import '../../features/orders/presentation/cubit/orders_cubit.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../dependency_injection/injection_container.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
      initialLocation: RouteNames.splash,
      routes:[
        GoRoute(
          path: RouteNames.splash,
          builder: (context, state) => const SplashPage(),
        ),
        GoRoute(
          path: RouteNames.login,
          pageBuilder: (context, state) {
            return CustomTransitionPage(
              key: state.pageKey,
              child: const LoginPage(),
              transitionDuration: const Duration(milliseconds: 400),
              transitionsBuilder:
                  (context, animation, secondaryAnimation, child) {
                return FadeTransition(
                  opacity: animation,
                  child: child,
                );
              },
            );
          },
        ),
        GoRoute(
          path: RouteNames.register,
          builder: (context,state) => const RegisterPage(),
        ),
        GoRoute(
          path: RouteNames.address,
          builder: (context, state) {
            final registerData = state.extra as RegisterDataEntity;

            return AddressPage(
              registerData: registerData,
            );
          },
        ),
        GoRoute(
          path: RouteNames.verifyEmail,
          builder: (context, state) {
            return BlocProvider(
              create: (_) => sl<AuthCubit>(),
              child: VerifyEmailPage(
                user: state.extra as UserEntity,
              ),
            );
          },
        ),
        GoRoute(
          path: RouteNames.forgotPassword,
          builder: (context,state) => const ForgotPasswordPage(),
        ),
        GoRoute(
          path: RouteNames.home,
          pageBuilder: (context, state) {
            final user = state.extra as UserEntity;
            return CustomTransitionPage(
              key: state.pageKey,
              child: HomePage(user: user,),
              transitionDuration: const Duration(milliseconds: 400),
              transitionsBuilder:
                  (context, animation, secondaryAnimation, child) {
                return FadeTransition(
                  opacity: animation,
                  child: child,
                );
              },
            );
          },
        ),
        GoRoute(
            path: RouteNames.product,
            builder: (context, state){
              final product = state.extra as ProductEntity;
              return ProductDetailsPage(product: product);
            }
        ),
        GoRoute(
            path: RouteNames.navigation,
            builder: (context, state){
              final user = state.extra as UserEntity;
              return NavigationPage(user: user);
            }
        ),
        GoRoute(
          path: RouteNames.checkout,
          builder: (context, state) {
            final data = state.extra as Map<String, dynamic>;

            return BlocProvider.value(
              value: data['cartCubit'] as CartCubit,
              child: CheckoutPage(
                user: data['user'] as UserEntity,
              ),
            );
          },
        ),
        GoRoute(
            path: RouteNames.selectDeliveryAddress,
            builder: (context,state){
              final address = state.extra as AddressEntity;
              return SelectDeliveryAddressPage(currentAddress: address);
            }
        ),
        GoRoute(
            path: RouteNames.myOrders,
            builder: (context,state){
              final user = state.extra as UserEntity;
              return OrdersPage(user: user);
            }
        ),
        GoRoute(
          path: RouteNames.orderDetails,
          builder: (context, state) {
            final data = state.extra as Map<String, dynamic>;
            final order = data['order'] as OrderEntity;
            final user = data['user'] as UserEntity;
            final orderCubit = data['orderCubit'] as OrdersCubit;

            return BlocProvider.value(
              value: orderCubit,
              child: OrderDetailsPage(
                order: order,
                user: user,
              ),
            );
          },
        ),
        GoRoute(
            path: RouteNames.setting,
            builder: (context,state){
              return SettingPage();
            }
        ),
        GoRoute(
            path: RouteNames.editProfile,
            builder: (context,state){
              final user = state.extra as UserEntity;
              return BlocProvider(
                  create: (_) => sl<ProfileCubit>(),
                  child: EditProfilePage(user: user),
              );
            }
        ),
        GoRoute(
          path: RouteNames.favorite,
          builder: (context, state) {
            return BlocProvider(
              create: (_) => sl<FavoriteCubit>(),
              child: const FavoritePage(),
            );
          },
        ),
        GoRoute(
          path: RouteNames.categoryProducts,
          builder: (context, state) {
            final data = state.extra as Map<String, dynamic>;

            return MultiBlocProvider(
              providers: [
                BlocProvider.value(
                  value: data['favoriteCubit'] as FavoriteCubit,
                ),
                BlocProvider.value(
                  value: data['cartCubit'] as CartCubit,
                ),
              ],
              child: CategoryProductsPage(
                category: data['category'] as CategoryEntity,
                products: data['products'] as List<ProductEntity>,
              ),
            );
          },
        ),
        GoRoute(
          path: RouteNames.allCategories,
          builder: (context, state) {
            final data = state.extra as Map<String, dynamic>;

            return MultiBlocProvider(
              providers: [
                BlocProvider.value(
                  value: data['favoriteCubit'] as FavoriteCubit,
                ),
                BlocProvider.value(
                  value: data['cartCubit'] as CartCubit,
                ),
              ],
              child: AllCategoriesPage(
                categories: data['categories'] as List<CategoryEntity>,
                products: data['products'] as List<ProductEntity>,
              ),
            );
          },
        ),

      ],
  );
}