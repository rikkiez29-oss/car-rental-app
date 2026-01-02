import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '/auth/base_auth_user_provider.dart';

import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) =>
          appStateNotifier.loggedIn ? HomeWidget() : FrontPageWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) =>
              appStateNotifier.loggedIn ? HomeWidget() : FrontPageWidget(),
        ),
        FFRoute(
          name: FrontPageWidget.routeName,
          path: FrontPageWidget.routePath,
          builder: (context, params) => FrontPageWidget(),
        ),
        FFRoute(
          name: LoginpageWidget.routeName,
          path: LoginpageWidget.routePath,
          builder: (context, params) => LoginpageWidget(),
        ),
        FFRoute(
          name: LogineditWidget.routeName,
          path: LogineditWidget.routePath,
          builder: (context, params) => LogineditWidget(),
        ),
        FFRoute(
          name: HomeWidget.routeName,
          path: HomeWidget.routePath,
          builder: (context, params) => HomeWidget(),
        ),
        FFRoute(
          name: SearchscreenWidget.routeName,
          path: SearchscreenWidget.routePath,
          builder: (context, params) => SearchscreenWidget(),
        ),
        FFRoute(
          name: FindingCarSUVWidget.routeName,
          path: FindingCarSUVWidget.routePath,
          builder: (context, params) => FindingCarSUVWidget(),
        ),
        FFRoute(
          name: FindingCarHatchbackWidget.routeName,
          path: FindingCarHatchbackWidget.routePath,
          builder: (context, params) => FindingCarHatchbackWidget(),
        ),
        FFRoute(
          name: FindingCarSedanWidget.routeName,
          path: FindingCarSedanWidget.routePath,
          builder: (context, params) => FindingCarSedanWidget(),
        ),
        FFRoute(
          name: FindingCarMPVWidget.routeName,
          path: FindingCarMPVWidget.routePath,
          builder: (context, params) => FindingCarMPVWidget(),
        ),
        FFRoute(
          name: FindingCarElectricCarWidget.routeName,
          path: FindingCarElectricCarWidget.routePath,
          builder: (context, params) => FindingCarElectricCarWidget(),
        ),
        FFRoute(
          name: SignupWidget.routeName,
          path: SignupWidget.routePath,
          builder: (context, params) => SignupWidget(),
        ),
        FFRoute(
          name: PeroduaBrandWidget.routeName,
          path: PeroduaBrandWidget.routePath,
          builder: (context, params) => PeroduaBrandWidget(),
        ),
        FFRoute(
          name: BookingperoduamyviWidget.routeName,
          path: BookingperoduamyviWidget.routePath,
          builder: (context, params) => BookingperoduamyviWidget(),
        ),
        FFRoute(
          name: HondaBrandWidget.routeName,
          path: HondaBrandWidget.routePath,
          builder: (context, params) => HondaBrandWidget(),
        ),
        FFRoute(
          name: ProtonBrandWidget.routeName,
          path: ProtonBrandWidget.routePath,
          builder: (context, params) => ProtonBrandWidget(),
        ),
        FFRoute(
          name: ToyotaBrandWidget.routeName,
          path: ToyotaBrandWidget.routePath,
          builder: (context, params) => ToyotaBrandWidget(),
        ),
        FFRoute(
          name: CarlayoutHondaCityWidget.routeName,
          path: CarlayoutHondaCityWidget.routePath,
          builder: (context, params) => CarlayoutHondaCityWidget(),
        ),
        FFRoute(
          name: CarlayoutPeroduaAxiaAV2023Widget.routeName,
          path: CarlayoutPeroduaAxiaAV2023Widget.routePath,
          builder: (context, params) => CarlayoutPeroduaAxiaAV2023Widget(),
        ),
        FFRoute(
          name: CarlayoutProtoneMas7Widget.routeName,
          path: CarlayoutProtoneMas7Widget.routePath,
          builder: (context, params) => CarlayoutProtoneMas7Widget(),
        ),
        FFRoute(
          name: CarlayoutToyotaCamry2018Widget.routeName,
          path: CarlayoutToyotaCamry2018Widget.routePath,
          builder: (context, params) => CarlayoutToyotaCamry2018Widget(),
        ),
        FFRoute(
          name: CarlayoutHondaHRVWidget.routeName,
          path: CarlayoutHondaHRVWidget.routePath,
          builder: (context, params) => CarlayoutHondaHRVWidget(),
        ),
        FFRoute(
          name: CarlayoutperoduamyviWidget.routeName,
          path: CarlayoutperoduamyviWidget.routePath,
          builder: (context, params) => CarlayoutperoduamyviWidget(),
        ),
        FFRoute(
          name: Carlayoutprotonx70Widget.routeName,
          path: Carlayoutprotonx70Widget.routePath,
          builder: (context, params) => Carlayoutprotonx70Widget(),
        ),
        FFRoute(
          name: CarlayouttoyotaharrierWidget.routeName,
          path: CarlayouttoyotaharrierWidget.routePath,
          builder: (context, params) => CarlayouttoyotaharrierWidget(),
        ),
        FFRoute(
          name: Carlayouhondacivicfl5Widget.routeName,
          path: Carlayouhondacivicfl5Widget.routePath,
          builder: (context, params) => Carlayouhondacivicfl5Widget(),
        ),
        FFRoute(
          name: CarlayoutperoduabezzaWidget.routeName,
          path: CarlayoutperoduabezzaWidget.routePath,
          builder: (context, params) => CarlayoutperoduabezzaWidget(),
        ),
        FFRoute(
          name: Carlayoutprotons70Widget.routeName,
          path: Carlayoutprotons70Widget.routePath,
          builder: (context, params) => Carlayoutprotons70Widget(),
        ),
        FFRoute(
          name: CarlayoutToyotaAvanza2008Widget.routeName,
          path: CarlayoutToyotaAvanza2008Widget.routePath,
          builder: (context, params) => CarlayoutToyotaAvanza2008Widget(),
        ),
        FFRoute(
          name: CarlayoutPeroduaAtivaAdvanceAV2023Widget.routeName,
          path: CarlayoutPeroduaAtivaAdvanceAV2023Widget.routePath,
          builder: (context, params) =>
              CarlayoutPeroduaAtivaAdvanceAV2023Widget(),
        ),
        FFRoute(
          name: PastreviewWidget.routeName,
          path: PastreviewWidget.routePath,
          builder: (context, params) => PastreviewWidget(),
        ),
        FFRoute(
          name: FeedbackWidget.routeName,
          path: FeedbackWidget.routePath,
          builder: (context, params) => FeedbackWidget(),
        ),
        FFRoute(
          name: FeedbacksubmitWidget.routeName,
          path: FeedbacksubmitWidget.routePath,
          builder: (context, params) => FeedbacksubmitWidget(),
        ),
        FFRoute(
          name: MessageWidget.routeName,
          path: MessageWidget.routePath,
          builder: (context, params) => MessageWidget(),
        ),
        FFRoute(
          name: BookingPeroduaAxiaAV2023Widget.routeName,
          path: BookingPeroduaAxiaAV2023Widget.routePath,
          builder: (context, params) => BookingPeroduaAxiaAV2023Widget(),
        ),
        FFRoute(
          name: BookingHondaHRVWidget.routeName,
          path: BookingHondaHRVWidget.routePath,
          builder: (context, params) => BookingHondaHRVWidget(),
        ),
        FFRoute(
          name: Bookingprotons70Widget.routeName,
          path: Bookingprotons70Widget.routePath,
          builder: (context, params) => Bookingprotons70Widget(),
        ),
        FFRoute(
          name: BookingprotoneMas7Widget.routeName,
          path: BookingprotoneMas7Widget.routePath,
          builder: (context, params) => BookingprotoneMas7Widget(),
        ),
        FFRoute(
          name: BookingperoduabezzaWidget.routeName,
          path: BookingperoduabezzaWidget.routePath,
          builder: (context, params) => BookingperoduabezzaWidget(),
        ),
        FFRoute(
          name: BookingPeroduaAtivaAdvanceAV2023Widget.routeName,
          path: BookingPeroduaAtivaAdvanceAV2023Widget.routePath,
          builder: (context, params) =>
              BookingPeroduaAtivaAdvanceAV2023Widget(),
        ),
        FFRoute(
          name: BookingtoyotaharrierWidget.routeName,
          path: BookingtoyotaharrierWidget.routePath,
          builder: (context, params) => BookingtoyotaharrierWidget(),
        ),
        FFRoute(
          name: BookingToyotaAvanza2011Widget.routeName,
          path: BookingToyotaAvanza2011Widget.routePath,
          builder: (context, params) => BookingToyotaAvanza2011Widget(),
        ),
        FFRoute(
          name: BookingToyotaAvanza2015Widget.routeName,
          path: BookingToyotaAvanza2015Widget.routePath,
          builder: (context, params) => BookingToyotaAvanza2015Widget(),
        ),
        FFRoute(
          name: BookingToyotaCamry2018Widget.routeName,
          path: BookingToyotaCamry2018Widget.routePath,
          builder: (context, params) => BookingToyotaCamry2018Widget(),
        ),
        FFRoute(
          name: Bookingprotonx70Widget.routeName,
          path: Bookingprotonx70Widget.routePath,
          builder: (context, params) => Bookingprotonx70Widget(),
        ),
        FFRoute(
          name: BookinghondacivictypeRWidget.routeName,
          path: BookinghondacivictypeRWidget.routePath,
          builder: (context, params) => BookinghondacivictypeRWidget(),
        ),
        FFRoute(
          name: BookingHondaCityWidget.routeName,
          path: BookingHondaCityWidget.routePath,
          builder: (context, params) => BookingHondaCityWidget(),
        ),
        FFRoute(
          name: PaymentOptionWidget.routeName,
          path: PaymentOptionWidget.routePath,
          builder: (context, params) => PaymentOptionWidget(),
        ),
        FFRoute(
          name: QrWidget.routeName,
          path: QrWidget.routePath,
          builder: (context, params) => QrWidget(),
        ),
        FFRoute(
          name: CalenderWidget.routeName,
          path: CalenderWidget.routePath,
          builder: (context, params) => CalenderWidget(),
        ),
        FFRoute(
          name: SafetyWidget.routeName,
          path: SafetyWidget.routePath,
          builder: (context, params) => SafetyWidget(),
        ),
        FFRoute(
          name: BookingconfirmationWidget.routeName,
          path: BookingconfirmationWidget.routePath,
          builder: (context, params) => BookingconfirmationWidget(),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    List<String>? collectionNamePath,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      collectionNamePath: collectionNamePath,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/frontPage';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Center(
                  child: SizedBox(
                    width: 50.0,
                    height: 50.0,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        FlutterFlowTheme.of(context).primary,
                      ),
                    ),
                  ),
                )
              : page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
