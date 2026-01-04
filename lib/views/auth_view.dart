import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:instagram_clone/views/authentication/login/login_view.dart';
import 'package:instagram_clone/views/main/main_view.dart';

import '../state/auth/providers/is_logged_in_provider.dart';

class AuthView extends StatelessWidget {
  const AuthView({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer(builder: (context, ref, child) {
      final isLoggedIn = ref.watch(isLoggedInProvider);
      if (isLoggedIn) {
        return const MainView();
      } else {
        return const LoginView();
      }
    });
  }
}
