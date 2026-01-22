// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'router.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$rootRoute, $monthRoute];

RouteBase get $rootRoute =>
    GoRouteData.$route(path: '/', factory: $RootRoute._fromState);

mixin $RootRoute on GoRouteData {
  static RootRoute _fromState(GoRouterState state) => const RootRoute();

  @override
  String get location => GoRouteData.$location('/');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $monthRoute => GoRouteData.$route(
  path: '/month/:yearmonth',
  factory: $MonthRoute._fromState,
);

mixin $MonthRoute on GoRouteData {
  static MonthRoute _fromState(GoRouterState state) =>
      MonthRoute(yearmonth: state.pathParameters['yearmonth']!);

  MonthRoute get _self => this as MonthRoute;

  @override
  String get location =>
      GoRouteData.$location('/month/${Uri.encodeComponent(_self.yearmonth)}');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
