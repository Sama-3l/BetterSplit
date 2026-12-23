import 'package:bettersplitapp/features/account/presentation/screens/about_the_app.dart';
import 'package:bettersplitapp/features/home/domain/entities/user.dart';
import 'package:bettersplitapp/features/main_app/presentation/screens/main_app.dart';
import 'package:bettersplitapp/features/trip_screen/domain/entities/trip.dart';
import 'package:bettersplitapp/features/trip_screen/presentation/screens/trip_screen.dart';
import 'package:bettersplitapp/routes/app_route_constants.dart';
import 'package:bettersplitapp/routes/slide_page_transition.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  final GoRouter router = GoRouter(
    routes: [
      _route(Routes.homeScreen, (state) => const ContentView()),
      _route(Routes.tripScreen, (state) {
        final extra = state.extra as Map<String, dynamic>;
        return TripScreen(
          trip: extra['trip'] as TripEntity,
          currUser: extra['currUser'] as UserEntity,
        );
      }),
      _route(Routes.aboutTheApp, (state) => AboutTheApp()),
    ],
  );

  static GoRoute _route(String route, Widget Function(GoRouterState) builder) {
    return GoRoute(
      name: route,
      path: route,
      pageBuilder: (context, state) => SlidePage(
        key: state.pageKey,
        name: state.name,
        child: builder(state),
      ),
    );
  }
}
