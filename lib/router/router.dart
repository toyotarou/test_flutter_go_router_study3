import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../extensions/extensions.dart';

import '../screens/home_screen.dart';

part 'router.g.dart';

/// go_router インスタンス（MaterialApp.router に渡す）
final GoRouter appRouter = GoRouter(routes: $appRoutes);

/////////////////////////////////////////

/// 初期表示用：本日の年月へリダイレクト
@TypedGoRoute<RootRoute>(path: '/')
class RootRoute extends GoRouteData with $RootRoute {
  const RootRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const SizedBox.shrink();

  @override
  String? redirect(BuildContext context, GoRouterState state) => '/month/${DateTime.now().yyyymm}';
}

//==========

/// 月表示
@TypedGoRoute<MonthRoute>(path: '/month/:yearmonth')
class MonthRoute extends GoRouteData with $MonthRoute {
  const MonthRoute({required this.yearmonth});

  /// 例: "2026-01"
  final String yearmonth;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return HomeScreen(yearmonth: DateTime(yearmonth.split('-')[0].toInt(), yearmonth.split('-')[1].toInt()));
  }
}
