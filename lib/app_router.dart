import 'package:attendance/Views/Auth/View/Auth.dart';
import 'package:attendance/Views/Introduction.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final gorouter =Provider<GoRouter>((ref){
  return GoRouter(
    initialLocation: '/splash',
    debugLogDiagnostics: true,
    // refreshListenable: GoRouterRefreshStream(ref.watch(authProvider.notifier).stream),
    
    redirect: (context, state) async{
      final loggingIn = state.matchedLocation == '/login';
      
      // If not logged in, send to login unless already there
      // if (!isLoggedIn && !loggingIn) return '/login';

      // // If logged in but trying to access login or splash, redirect to home
      // if (isLoggedIn && (loggingIn || state.matchedLocation == '/splash')) {
      //   return '/dashboard/home';
      // }

      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const Introduction(),
      ),
      GoRoute(path: '/login' ,name: 'login', builder: (context, state) => const Auth()),
      


  ]);

});