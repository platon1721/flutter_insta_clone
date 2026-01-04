

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:instagram_clone/views/auth_view.dart';
import 'package:instagram_clone/views/authentication/register/register_view.dart';

/// The route configuration.
final GoRouter router = GoRouter(
  routes: <GoRoute>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const AuthView();
      },
    ),
    GoRoute(
      path: '/register',
      builder: (BuildContext context, GoRouterState state) {
        return const RegisterView();
      },
    )
  ]
);