
import 'package:acne_detection/core/utils/router/routes_name.dart';
import 'package:acne_detection/feature/auth/presentation/forgot_password_view.dart';
import 'package:acne_detection/feature/auth/presentation/log_in_view.dart';
import 'package:acne_detection/feature/auth/presentation/sign_up_view.dart';
import 'package:acne_detection/feature/chat/presentation/chat_view.dart';
import 'package:acne_detection/feature/home/presentation/home_view.dart';
import 'package:acne_detection/feature/scan_history/presentation/scan_history.dart';
import 'package:acne_detection/feature/splash/presentation/splash_view.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static final router = GoRouter(
    redirect: (context, state) {
      final user = FirebaseAuth.instance.currentUser;
      
      if (user != null && state.name != RoutesName.home) {
        return RoutesName.home;
      }

      if (user == null && state.name == RoutesName.home) {
        return RoutesName.logIn;
      }

      return null;
    },
    routes: [
    
    
      GoRoute(
        path: RoutesName.logIn,
        name: RoutesName.logIn,
        builder: (context, state) => const LoginView(),
      ),
      GoRoute(
        path: RoutesName.signup,
        name: RoutesName.signup,
        builder: (context, state) => const SignupView(),
      ),
      GoRoute(
        path: RoutesName.forgotPassword,
        name: RoutesName.forgotPassword,
        builder: (context, state) => const ForgotPasswordView(),
      ),
      GoRoute(
        path: RoutesName.home,
        name: RoutesName.home,
        builder: (context, state) => const HomeView(),
      ),

           GoRoute(
        path: RoutesName.scanHistory,
        name: RoutesName.scanHistory,
        builder: (context, state) => const ScanHistory(),
      ),

                 GoRoute(
        path: RoutesName.chat,
        name: RoutesName.chat,
        builder: (context, state) => const ChatView(),
      ),
                 GoRoute(
        path: RoutesName.splash,
        name: RoutesName.splash,
        builder: (context, state) => const SplashView(),
      ),
      
    ],
  );
}
